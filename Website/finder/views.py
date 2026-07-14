from django.shortcuts import render, get_object_or_404, redirect
from django.core.paginator import Paginator, EmptyPage, PageNotAnInteger
from django.db.models import Q
from .models import Finder, BloodRequest
from blood_bank.models import BloodBank
from core.models import User, City, BloodGroup, Admin


def _get_current_user(request):
    """Get the current user, falling back to session-stored user_id when
    Django's built-in auth middleware loses the user (which happens because
    the custom User model overrides is_active/last_login fields to None,
    breaking the session-auth-hash verification cycle)."""
    if request.user.is_authenticated:
        return request.user
    user_id = request.session.get('lifedrop_user_id')
    if user_id:
        try:
            return User.objects.get(pk=user_id)
        except User.DoesNotExist:
            pass
    return None


def finder_dashboard(request):
    """Finder dashboard - show blood requests"""
    user = _get_current_user(request)
    if not user:
        return redirect('login')

    try:
        finder = Finder.objects.select_related('user').get(user=user)
    except Finder.DoesNotExist:
        if user.role == 'donor':
            return redirect('donor:dashboard')
        elif user.role == 'admin':
            return redirect('blood_bank:dashboard')
        return redirect('home')

    if finder:
        blood_requests = BloodRequest.objects.filter(
            finder=finder
        ).select_related('blood_group', 'city', 'finder').order_by('-request_date')
    else:
        blood_requests = BloodRequest.objects.select_related(
            'blood_group', 'city', 'finder', 'finder__user'
        ).order_by('-request_date')[:5]

    # Pagination
    paginator = Paginator(blood_requests, 20)
    page = request.GET.get('page')
    try:
        requests_page = paginator.page(page)
    except PageNotAnInteger:
        requests_page = paginator.page(1)
    except EmptyPage:
        requests_page = paginator.page(paginator.num_pages)

    context = {
        'finder': finder,
        'requests': requests_page,
        'blood_banks': BloodBank.objects.select_related('city').order_by('blood_bank_name')[:4],
        'open_request_count': blood_requests.filter(status='pending').count(),
        'urgent_request_count': blood_requests.filter(urgency_level='high', status='pending').count(),
        'fulfilled_request_count': blood_requests.filter(status='fulfilled').count(),
        'paginator': paginator,
        'page_obj': requests_page,
    }
    return render(request, 'finder/dashboard.html', context)


def create_blood_request(request):
    """Create a new blood request"""
    user = _get_current_user(request)
    finder = None

    if user:
        try:
            finder = Finder.objects.get(user=user)
        except Finder.DoesNotExist:
            finder = None

    if request.method == 'POST':
        patient_name = request.POST.get('patient_name')
        hospital_name = request.POST.get('hospital')
        blood_group_name = request.POST.get('blood_group')
        units = request.POST.get('units')
        city_name = request.POST.get('city')
        priority = request.POST.get('priority')
        notes = request.POST.get('notes')

        city, _ = City.objects.get_or_create(city_name=city_name)

        blood_group = BloodGroup.objects.filter(blood_group_name=blood_group_name).first()
        if not blood_group:
            blood_group = BloodGroup.objects.first()

        if not finder:
            if user:
                finder = Finder.objects.create(user=user)
            else:
                # Guest request — attach to first available finder
                finder = Finder.objects.first()

        admin = Admin.objects.first()

        priority_map = {
            'urgent': 'high',
            'pending': 'medium',
            'scheduled': 'low',
        }
        urgency = priority_map.get(priority, 'medium')

        BloodRequest.objects.create(
            finder=finder,
            blood_group=blood_group,
            city=city,
            admin=admin,
            urgency_level=urgency,
            status='pending',
            message=f"Patient: {patient_name}. Hospital: {hospital_name}. Notes: {notes or ''}",
        )

        return redirect('finder:dashboard')

    context = {
        'finder': finder,
    }
    return render(request, 'finder/create-request.html', context)


def track_requests(request):
    """General request tracking page."""
    blood_request = BloodRequest.objects.select_related('blood_group', 'city', 'finder').order_by('-request_date').first()
    return render(request, 'finder/track-request.html', {'blood_request': blood_request})


def track_request(request, request_id):
    """Track a specific blood request"""
    blood_request = get_object_or_404(BloodRequest, request_id=request_id)
    context = {
        'blood_request': blood_request,
    }
    return render(request, 'finder/track-request.html', context)
