from django.shortcuts import render, get_object_or_404, redirect
from django.core.paginator import Paginator, EmptyPage, PageNotAnInteger
from django.db.models import Q
from .models import Donor, DonationHistory
from blood_bank.models import BloodBank
from core.models import City, BloodGroup, User, DonorDisease, DonorAllergy, DonorChronicCondition
from finder.models import BloodRequest

def _get_current_user(request):
    """Get current user from active auth state or session user_id backup."""
    if request.user.is_authenticated:
        return request.user
    user_id = request.session.get('lifedrop_user_id')
    if user_id:
        try:
            return User.objects.get(pk=user_id)
        except User.DoesNotExist:
            pass
    return None



def donor_dashboard(request):
    """Donor dashboard - show donor profile and recent donations"""
    user = _get_current_user(request)
    if not user:
        return redirect('login')
    
    try:
        donor = Donor.objects.select_related('user', 'blood_group', 'city').get(user=user)
    except Donor.DoesNotExist:
        if user.role == 'finder':
            return redirect('finder:dashboard')
        elif user.role == 'admin':
            return redirect('blood_bank:dashboard')
        return redirect('home')

    donations = DonationHistory.objects.none()
    matching_requests = BloodRequest.objects.none()
    city_blood_banks = BloodBank.objects.none()
    if donor:
        donations = DonationHistory.objects.filter(donor=donor).select_related(
            'blood_bank', 'blood_group'
        ).order_by('-donation_date')[:5]
        matching_requests = BloodRequest.objects.filter(
            blood_group=donor.blood_group,
            city=donor.city,
            status='pending',
        ).select_related('blood_group', 'city').order_by('-request_date')[:3]
        city_blood_banks = BloodBank.objects.filter(city=donor.city).order_by('blood_bank_name')[:2]
    
    context = {
        'donor': donor,
        'donations': donations,
        'matching_request_count': matching_requests.count(),
        'matching_requests': matching_requests,
        'city_blood_bank_count': city_blood_banks.count(),
        'city_blood_banks': city_blood_banks,
    }
    return render(request, 'donor/dashboard.html', context)


def donation_history(request):
    """Paginated donation history for a donor"""
    user = _get_current_user(request)
    if not user:
        return redirect('login')
    
    try:
        donor = Donor.objects.get(user=user)
    except Donor.DoesNotExist:
        if user.role == 'finder':
            return redirect('finder:dashboard')
        elif user.role == 'admin':
            return redirect('blood_bank:dashboard')
        return redirect('home')
    
    # Get donations with filters
    donations = DonationHistory.objects.filter(
        donor=donor
    ).select_related('blood_bank', 'blood_group').order_by('-donation_date')
    
    # Pagination
    paginator = Paginator(donations, 20)  # Show 20 donations per page
    page = request.GET.get('page')
    
    try:
        donations_page = paginator.page(page)
    except PageNotAnInteger:
        donations_page = paginator.page(1)
    except EmptyPage:
        donations_page = paginator.page(paginator.num_pages)
    
    context = {
        'donor': donor,
        'donations': donations_page,
        'paginator': paginator,
        'page_obj': donations_page,
    }
    return render(request, 'donor/donation-history.html', context)


def donor_profile(request):
    """Donor profile view"""
    user = _get_current_user(request)
    if not user:
        return redirect('login')
    
    try:
        donor = Donor.objects.select_related('user', 'blood_group', 'city').prefetch_related(
            'diseases', 'allergies', 'chronic_conditions'
        ).get(user=user)
    except Donor.DoesNotExist:
        if user.role == 'finder':
            return redirect('finder:dashboard')
        elif user.role == 'admin':
            return redirect('blood_bank:dashboard')
        return redirect('home')
    
    if request.method == 'POST':
        name = request.POST.get('name')
        email = request.POST.get('email')
        phone = request.POST.get('phone')
        city_name = request.POST.get('city')
        blood_group_name = request.POST.get('blood_group')
        weight = request.POST.get('weight')
        notes = request.POST.get('notes')
        
        # New medical parameters
        diseases_str = request.POST.get('diseases', '')
        allergies_str = request.POST.get('allergies', '')
        chronic_str = request.POST.get('chronic_conditions', '')
        
        target_user = user
        if target_user:
            target_user.name = name
            target_user.email = email
            target_user.phone = phone
            target_user.save()
            
        city, _ = City.objects.get_or_create(city_name=city_name)
        blood_group = BloodGroup.objects.filter(blood_group_name=blood_group_name).first()
        
        if donor:
            donor.city = city
            if blood_group:
                donor.blood_group = blood_group
            donor.weight = weight if weight else None
            donor.health_status = notes
            
            # Recalculate age if date_of_birth is available on User
            if target_user and target_user.date_of_birth:
                from datetime import date
                try:
                    dob = target_user.date_of_birth
                    today = date.today()
                    donor.age = today.year - dob.year - ((today.month, today.day) < (dob.month, dob.day))
                except Exception:
                    pass
            donor.save()
            
            # Update Diseases
            donor.diseases.all().delete()
            if diseases_str:
                for d in [item.strip() for item in diseases_str.split(",") if item.strip()]:
                    DonorDisease.objects.create(donor=donor, disease_name=d)
                    
            # Update Allergies
            donor.allergies.all().delete()
            if allergies_str:
                for a in [item.strip() for item in allergies_str.split(",") if item.strip()]:
                    DonorAllergy.objects.create(donor=donor, allergy_name=a)
                    
            # Update Chronic Conditions
            donor.chronic_conditions.all().delete()
            if chronic_str:
                for c in [item.strip() for item in chronic_str.split(",") if item.strip()]:
                    DonorChronicCondition.objects.create(donor=donor, condition_name=c)
            
        return redirect('donor:dashboard')
        
    context = {
        'donor': donor,
    }
    return render(request, 'donor/profile.html', context)
