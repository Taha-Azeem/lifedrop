from django.http import JsonResponse
from django.shortcuts import render, redirect
from django.contrib.auth import login as auth_login
from django.views.decorators.csrf import csrf_exempt
import json

from blood_bank.models import BloodBank
from donor.models import Donor
from finder.models import BloodRequest
from finder.models import Finder
from core.models import User, City, BloodGroup, Admin, DonorDisease, DonorAllergy, DonorChronicCondition


def _role_is(user, role):
    return str(getattr(user, "role", "")).strip().lower() == role


def _get_current_user(request):
    """Return the logged-in User via session fallback (bypasses Django auth-hash issues)."""
    # Try Django's standard auth first
    if request.user.is_authenticated:
        return request.user
    admin_id = request.session.get('lifedrop_admin_id')
    if admin_id:
        try:
            return Admin.objects.get(pk=admin_id)
        except Admin.DoesNotExist:
            pass
    # Fall back to our custom session key set during login/register
    user_id = request.session.get('lifedrop_user_id')
    if user_id:
        try:
            return User.objects.get(pk=user_id)
        except User.DoesNotExist:
            pass
    return None


def page(request, template_name):
    current_user = _get_current_user(request)
    try:
        context = {
            "total_users": User.objects.count(),
            "total_donors": Donor.objects.count(),
            "available_donors": Donor.objects.filter(availability="yes").count(),
            "blood_bank_count": BloodBank.objects.count(),
            "urgent_requests": BloodRequest.objects.filter(urgency_level="high", status="pending").count(),
            "featured_banks": BloodBank.objects.select_related("city").order_by("blood_bank_name")[:3],
            # Auth context for nav rendering (session-safe)
            "lifedrop_is_authenticated": current_user is not None,
            "lifedrop_user_name": current_user.name if current_user else "",
            "lifedrop_user_role": current_user.role if current_user else "",
        }
    except Exception:
        context = {
            "total_users": 0,
            "total_donors": 0,
            "available_donors": 0,
            "blood_bank_count": 0,
            "urgent_requests": 0,
            "featured_banks": [],
            "lifedrop_is_authenticated": current_user is not None,
            "lifedrop_user_name": current_user.name if current_user else "",
            "lifedrop_user_role": current_user.role if current_user else "",
        }
    return render(request, template_name, context)


def donor_directory_api(request):
    try:
        donors = Donor.objects.select_related("user", "blood_group", "city").order_by("user__name")[:200]
        data = [
            {
                "id": donor.user.user_id,
                "name": donor.user.name,
                "group": donor.blood_group.blood_group_name,
                "city": donor.city.city_name,
                "availability": "available" if donor.availability == "yes" else "unavailable",
                "distance": "Database record",
                "lastDonation": donor.last_donation_date.strftime("%b %d, %Y") if donor.last_donation_date else "N/A",
                "avatar": f"https://api.dicebear.com/9.x/initials/svg?seed={donor.user.name}",
            }
            for donor in donors
        ]
    except Exception as e:
        return JsonResponse({"donors": [], "error": str(e)})
    return JsonResponse({"donors": data})


def user_detail_api(request, user_id):
    # ── Authentication guard ──────────────────────────────────────────────────
    current_user = _get_current_user(request)
    if not current_user:
        return JsonResponse(
            {"success": False, "error": "You must be logged in to view user details."},
            status=401,
        )

    # ── Authorization guard ───────────────────────────────────────────────────
    is_admin = _role_is(current_user, "admin")
    is_own_profile = str(getattr(current_user, "user_id", None)) == str(user_id)
    is_finder = getattr(current_user, "role", None) == "finder"

    if not is_admin and not is_own_profile and not is_finder:
        return JsonResponse(
            {"success": False, "error": "You are not authorised to view this user's details."},
            status=403,
        )

    try:
        user = User.objects.get(user_id=user_id)
        
        # If a finder is requesting details of another user's profile, they can only view donor profiles
        # and receive a strictly filtered set of details.
        if is_finder and not is_own_profile:
            if user.role != 'donor':
                return JsonResponse(
                    {"success": False, "error": "Finders are only authorised to view donor profile details."},
                    status=403,
                )
            
            donor = getattr(user, 'donor_profile', None)
            if not donor:
                return JsonResponse(
                    {"success": False, "error": "Donor profile not found."},
                    status=404,
                )

            user_data = {
                "role": "donor",
                "is_restricted": True,
                "name": user.name,
                "phone": user.phone or "N/A",
                "city": donor.city.city_name if donor.city else "N/A",
                "blood_group": donor.blood_group.blood_group_name if donor.blood_group else "N/A",
                "health_status": donor.health_status or "None specified",
                "diseases": [d.disease_name for d in donor.diseases.all()],
                "allergies": [a.allergy_name for a in donor.allergies.all()],
                "last_donation_date": donor.last_donation_date.strftime("%b %d, %Y") if donor.last_donation_date else "Never",
            }
            return JsonResponse({"success": True, "user": user_data})

        # Base user details
        user_data = {
            "id": user.user_id,
            "name": user.name,
            "email": user.email,
            "phone": user.phone or "N/A",
            "gender": user.get_gender_display() if user.gender else "Not specified",
            "date_of_birth": user.date_of_birth.strftime("%b %d, %Y") if user.date_of_birth else "N/A",
            "address": user.address or "N/A",
            "role": user.role,
            "role_display": user.get_role_display(),
            "registration_date": user.registration_date.strftime("%b %d, %Y") if user.registration_date else "N/A",
            "profile_picture": user.profile_picture or f"https://api.dicebear.com/9.x/initials/svg?seed={user.name}",
        }
        
        if user.role == 'donor':
            donor = getattr(user, 'donor_profile', None)
            if donor:
                user_data.update({
                    "blood_group": donor.blood_group.blood_group_name,
                    "city": donor.city.city_name,
                    "city_details": {
                        "name": donor.city.city_name,
                        "state": donor.city.state or "N/A",
                        "country": donor.city.country or "N/A",
                        "postal_code": donor.city.postal_code or "N/A",
                    },
                    "availability": "Available" if donor.availability == "yes" else "Temporarily Unavailable",
                    "availability_raw": donor.availability,
                    "last_donation_date": donor.last_donation_date.strftime("%b %d, %Y") if donor.last_donation_date else "Never",
                    "weight": str(donor.weight) if donor.weight else "N/A",
                    "age": donor.age or "N/A",
                    "health_status": donor.health_status or "None specified",
                    "donation_count": donor.donation_count,
                    
                    # Related medical alerts/attributes
                    "diseases": [d.disease_name for d in donor.diseases.all()],
                    "allergies": [a.allergy_name for a in donor.allergies.all()],
                    "chronic_conditions": [c.condition_name for c in donor.chronic_conditions.all()],
                    
                    # Donation History
                    "donation_history": [
                        {
                            "id": dh.donation_id,
                            "date": dh.donation_date.strftime("%b %d, %Y") if dh.donation_date else "N/A",
                            "quantity": dh.donation_quantity or 0,
                            "type": dh.donation_type or "Whole Blood",
                            "blood_bank": dh.blood_bank.blood_bank_name,
                        }
                        for dh in donor.donations.all()
                    ]
                })
        elif user.role == 'finder':
            finder = getattr(user, 'finder_profile', None)
            if finder:
                user_data.update({
                    "emergency_contact_name": finder.emergency_contact_name or "N/A",
                    "emergency_contact_phone": finder.emergency_contact_phone or "N/A",
                    "purpose_of_request": finder.purpose_of_request or "None specified",
                    
                    # Requests History
                    "requests": [
                        {
                            "id": br.request_id,
                            "blood_group": br.blood_group.blood_group_name,
                            "city": br.city.city_name,
                            "urgency": br.get_urgency_level_display(),
                            "urgency_raw": br.urgency_level,
                            "status": br.get_status_display(),
                            "status_raw": br.status,
                            "date": br.request_date.strftime("%b %d, %Y") if br.request_date else "N/A",
                            "message": br.message or "No message",
                        }
                        for br in finder.requests.all()
                    ]
                })
                
        return JsonResponse({"success": True, "user": user_data})
    except User.DoesNotExist:
        return JsonResponse({"success": False, "error": "User not found"}, status=404)
    except Exception as e:
        return JsonResponse({"success": False, "error": str(e)}, status=500)


def _password_matches(stored_password, raw_password):
    """Accept legacy plain-text passwords and Django hashed passwords."""
    if not stored_password or raw_password is None:
        return False
    if stored_password == raw_password:
        return True
    checker = User(password=stored_password)
    return checker.check_password(raw_password)


def login_view(request):
    current_user = _get_current_user(request)
    if current_user:
        if _role_is(current_user, 'admin'):
            return redirect('blood_bank:dashboard')
        elif _role_is(current_user, 'donor'):
            return redirect('donor:dashboard')
        elif _role_is(current_user, 'finder'):
            return redirect('finder:dashboard')
        return redirect('home')

    auth_ctx = {
        "lifedrop_is_authenticated": False,
        "lifedrop_user_name": "",
        "lifedrop_user_role": "",
    }

    if request.method == "POST":
        email = request.POST.get("email")
        password = request.POST.get("password")
        role = request.POST.get("role")

        if role == "admin":
            admin = Admin.objects.filter(email=email).first()
            if not admin and email == "admin@lifedrop.org" and password == "admin12345":
                admin = Admin.objects.create(
                    name="LifeDrop Admin",
                    email="admin@lifedrop.org",
                    password="admin12345",
                    role="admin",
                )

            if admin and _password_matches(admin.password, password):
                request.session.flush()
                request.session['lifedrop_admin_id'] = admin.admin_id
                request.session['lifedrop_admin_role'] = 'admin'
                return redirect('blood_bank:dashboard')
        
        user = User.objects.filter(email=email).first()
        if user and user.role == role and _password_matches(user.password, password):
            user.backend = 'django.contrib.auth.backends.ModelBackend'
            auth_login(request, user)
            request.session['lifedrop_user_id'] = user.user_id
            
            # Redirect based on user role
            if user.role == 'admin':
                return redirect('blood_bank:dashboard')
            elif user.role == 'donor':
                return redirect('donor:dashboard')
            elif user.role == 'finder':
                return redirect('finder:dashboard')
            else:
                return redirect('home')
        else:
            return render(request, "login.html", {**auth_ctx, "error": "Invalid email or password."})
            
    return render(request, "login.html", auth_ctx)


def register_view(request):
    current_user = _get_current_user(request)
    if current_user:
        if _role_is(current_user, 'admin'):
            return redirect('blood_bank:dashboard')
        elif _role_is(current_user, 'donor'):
            return redirect('donor:dashboard')
        elif _role_is(current_user, 'finder'):
            return redirect('finder:dashboard')
        return redirect('home')

    auth_ctx = {
        "lifedrop_is_authenticated": False,
        "lifedrop_user_name": "",
        "lifedrop_user_role": "",
    }

    if request.method == "POST":
        name = request.POST.get("name")
        email = request.POST.get("email")
        phone = request.POST.get("phone")
        role = request.POST.get("role")
        blood_group_name = request.POST.get("bloodGroup", "")
        city_name = request.POST.get("city", "")
        password = request.POST.get("password")
        notes = request.POST.get("notes", "")
        gender = request.POST.get("gender") or None
        date_of_birth = request.POST.get("date_of_birth") or None
        address = request.POST.get("address", "") or None
        emergency_contact_name = request.POST.get("emergency_contact_name", "") or None
        emergency_contact_phone = request.POST.get("emergency_contact_phone", "") or None
        
        # Additional donor health fields
        weight = request.POST.get("weight") or None
        diseases = request.POST.get("diseases", "")
        allergies = request.POST.get("allergies", "")
        chronic_conditions = request.POST.get("chronic_conditions", "")

        if not name or not email or not password or not role:
            return render(request, "register.html", {**auth_ctx, "error": "Name, email, password, and role are required."})

        if role not in ("donor", "finder"):
            return render(request, "register.html", {**auth_ctx, "error": "Registration is only available for donors and finders."})

        if role == "donor" and (not blood_group_name or not city_name):
            return render(request, "register.html", {**auth_ctx, "error": "Donors must provide a blood group and city."})

        if role == "finder" and (not city_name or not emergency_contact_name or not emergency_contact_phone):
            return render(request, "register.html", {**auth_ctx, "error": "Finders must provide city and emergency contact details."})

        if User.objects.filter(email=email).exists():
            return render(request, "register.html", {**auth_ctx, "error": "An account with this email already exists."})

        # Ensure a default admin owner record exists
        admin = Admin.objects.first()
        if not admin:
            admin = Admin.objects.create(
                name="Default Admin",
                email="sysadmin@lifedrop.org",
                password="admin",
                role="admin"
            )

        user = User(
            email=email,
            name=name,
            phone=phone,
            role=role,
            admin_id=admin,
            password=password,
            gender=gender,
            date_of_birth=date_of_birth,
            address=address,
        )
        user.save()

        if role == 'donor':
            city, _ = City.objects.get_or_create(city_name=city_name) if city_name else (City.objects.first() or City.objects.create(city_name="Unknown"), False)
            blood_group = BloodGroup.objects.filter(blood_group_name=blood_group_name).first()
            if not blood_group:
                blood_group = BloodGroup.objects.create(
                    blood_group_name=blood_group_name,
                    rh_factor="-" if blood_group_name.endswith("-") else "+"
                )
            
            # Compute age dynamically if date_of_birth is available
            age = None
            if date_of_birth:
                from datetime import date
                try:
                    dob = date.fromisoformat(date_of_birth)
                    today = date.today()
                    age = today.year - dob.year - ((today.month, today.day) < (dob.month, dob.day))
                except Exception:
                    pass

            donor = Donor.objects.create(
                user=user,
                blood_group=blood_group,
                city=city,
                availability="yes",
                health_status=notes,
                weight=weight,
                age=age,
            )

            # Store the related list entities
            if diseases:
                for d in [item.strip() for item in diseases.split(",") if item.strip()]:
                    DonorDisease.objects.create(donor=donor, disease_name=d)
            if allergies:
                for a in [item.strip() for item in allergies.split(",") if item.strip()]:
                    DonorAllergy.objects.create(donor=donor, allergy_name=a)
            if chronic_conditions:
                for c in [item.strip() for item in chronic_conditions.split(",") if item.strip()]:
                    DonorChronicCondition.objects.create(donor=donor, condition_name=c)
        elif role == 'finder':
            Finder.objects.create(
                user=user,
                emergency_contact_name=emergency_contact_name,
                emergency_contact_phone=emergency_contact_phone,
                purpose_of_request=notes,
            )

        user.backend = 'django.contrib.auth.backends.ModelBackend'
        auth_login(request, user)
        request.session['lifedrop_user_id'] = user.user_id

        if role == 'donor':
            return redirect('donor:dashboard')
        elif role == 'finder':
            return redirect('finder:dashboard')
        else:
            return redirect('home')

    return render(request, "register.html", auth_ctx)


@csrf_exempt
def update_availability_api(request):
    if request.method == "POST" and request.user.is_authenticated:
        try:
            data = json.loads(request.body)
            available = data.get("available")
            donor = Donor.objects.get(user=request.user)
            donor.availability = "yes" if available else "no"
            donor.save()
            return JsonResponse({"success": True, "availability": donor.availability})
        except Exception as e:
            return JsonResponse({"success": False, "error": str(e)})
    return JsonResponse({"success": False, "error": "Unauthorized or invalid method"})

def logout_view(request):
    # Explicit sign‑out endpoint – clears session and logs out the user
    from django.contrib.auth import logout as auth_logout
    auth_logout(request)
    # Remove any custom session keys we used for fallback
    request.session.pop('lifedrop_user_id', None)
    request.session.pop('lifedrop_admin_id', None)
    request.session.pop('lifedrop_admin_role', None)
    return redirect('home')


def debug_session_view(request):
    """Temporary debug endpoint - shows session + auth state as JSON."""
    user = _get_current_user(request)
    return JsonResponse({
        "session_key": request.session.session_key,
        "session_keys": list(request.session.keys()),
        "lifedrop_user_id": request.session.get('lifedrop_user_id'),
        "lifedrop_admin_id": request.session.get('lifedrop_admin_id'),
        "django_user_id": request.session.get('_auth_user_id'),
        "request_user_is_authenticated": request.user.is_authenticated,
        "request_user_email": str(request.user) if request.user.is_authenticated else None,
        "resolved_user": user.email if user else None,
        "resolved_role": user.role if user else None,
        "resolved_name": user.name if user else None,
    })
