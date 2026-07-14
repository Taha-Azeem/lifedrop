import json

from django.shortcuts import render, redirect, get_object_or_404
from django.core.paginator import Paginator, EmptyPage, PageNotAnInteger
from django.db import IntegrityError
from django.db.models import Q, Sum, Count
from django.db.models.deletion import ProtectedError
from django.contrib import messages
from .models import BloodBank, BloodStock
from core.models import City, BloodGroup, User, Admin

def _role_is(user, role):
    return str(getattr(user, "role", "")).strip().lower() == role


def _get_current_user(request):
    """Get current user from active auth state or session user_id backup."""
    if request.user.is_authenticated:
        return request.user
    admin_id = request.session.get('lifedrop_admin_id')
    if admin_id:
        try:
            return Admin.objects.get(pk=admin_id)
        except Admin.DoesNotExist:
            pass
    user_id = request.session.get('lifedrop_user_id')
    if user_id:
        try:
            return User.objects.get(pk=user_id)
        except User.DoesNotExist:
            pass
    return None


def _get_current_admin(user):
    if isinstance(user, Admin):
        return user
    return getattr(user, "admin_id", None) or Admin.objects.first()

from finder.models import BloodRequest, Finder
from donor.models import Donor


def _ensure_user_role_profile(user):
    if user.role == 'donor':
        city = City.objects.first() or City.objects.create(city_name="Unknown")
        blood_group = BloodGroup.objects.first() or BloodGroup.objects.create(blood_group_name="O+", rh_factor="+")
        Donor.objects.get_or_create(
            user=user,
            defaults={
                "city": city,
                "blood_group": blood_group,
                "availability": "yes",
            },
        )
    elif user.role == 'finder':
        Finder.objects.get_or_create(user=user)


def blood_bank_dashboard(request):
    """Blood bank admin dashboard"""
    user = _get_current_user(request)
    if not user or not _role_is(user, 'admin'):
        return redirect('login')

    stock_by_group = list(
        BloodStock.objects.values("blood_group__blood_group_name")
        .annotate(total=Sum("quantity"))
        .order_by("blood_group__blood_group_name")
    )
    request_mix = list(
        BloodRequest.objects.values("status")
        .annotate(total=Count("request_id"))
        .order_by("status")
    )
    total_stock_units = BloodStock.objects.aggregate(total=Sum("quantity"))["total"] or 0
    total_requests = BloodRequest.objects.count()
    pending_requests = BloodRequest.objects.filter(status="pending").count()
    fulfilled_requests = BloodRequest.objects.filter(status="fulfilled").count()
    canceled_requests = BloodRequest.objects.filter(status="canceled").count()

    context = {
        'total_users': User.objects.count(),
        'available_donors': Donor.objects.filter(availability='yes').count(),
        'blood_bank_count': BloodBank.objects.count(),
        'urgent_requests': BloodRequest.objects.filter(urgency_level='high', status='pending').count(),
        'total_requests': total_requests,
        'pending_requests': pending_requests,
        'fulfilled_requests': fulfilled_requests,
        'canceled_requests': canceled_requests,
        'total_stock_units': total_stock_units,
        'low_stock_count': BloodStock.objects.filter(quantity__lte=30).count(),
        'spotlight_banks': BloodBank.objects.select_related('city').order_by('blood_bank_name')[:2],
        'low_stocks': BloodStock.objects.select_related('blood_bank', 'blood_group').filter(quantity__lte=30).order_by('quantity')[:3],
        'admin_user': user,
        'stock_chart_labels': json.dumps([row["blood_group__blood_group_name"] for row in stock_by_group]),
        'stock_chart_values': json.dumps([row["total"] or 0 for row in stock_by_group]),
        'request_chart_labels': json.dumps([row["status"].title() for row in request_mix]),
        'request_chart_values': json.dumps([row["total"] for row in request_mix]),
    }
    return render(request, 'admin/dashboard.html', context)


def blood_banks_list(request):
    """Paginated list of blood banks"""
    user = _get_current_user(request)
    if not user or not _role_is(user, 'admin'):
        return redirect('login')

    current_admin = _get_current_admin(user)

    if request.method == 'POST':
        action = request.POST.get('action')
        bank_id = request.POST.get('bank_id')

        if action == 'delete':
            bank = get_object_or_404(BloodBank, pk=bank_id)
            try:
                bank.delete()
                messages.success(request, "Blood bank deleted.")
            except ProtectedError:
                messages.error(request, "This blood bank is linked to donation history and cannot be deleted.")
            return redirect('blood_bank:blood_banks')

        if action in {'create', 'update'}:
            city_name = request.POST.get('city', '').strip()
            city, _ = City.objects.get_or_create(city_name=city_name or 'Unknown')
            capacity = request.POST.get('blood_storage_capacity') or None

            if action == 'update':
                bank = get_object_or_404(BloodBank, pk=bank_id)
            else:
                bank = BloodBank(admin=current_admin)

            bank.city = city
            bank.admin = bank.admin or current_admin
            bank.blood_bank_name = request.POST.get('blood_bank_name', '').strip()
            bank.address = request.POST.get('address', '').strip() or None
            bank.contact_number = request.POST.get('contact_number', '').strip() or None
            bank.email = request.POST.get('email', '').strip() or None
            bank.manager_name = request.POST.get('manager_name', '').strip() or None
            bank.opening_hours = request.POST.get('opening_hours', '').strip() or None
            bank.blood_storage_capacity = capacity
            try:
                bank.save()
                messages.success(request, "Blood bank saved.")
            except IntegrityError:
                messages.error(request, "Blood bank could not be saved. Please review the details.")
            return redirect('blood_bank:blood_banks')

    # Get filter parameters
    city_id = request.GET.get('city')
    status = request.GET.get('status')
    
    blood_banks = BloodBank.objects.select_related('city', 'admin').order_by('blood_bank_name')
    
    if city_id:
        blood_banks = blood_banks.filter(city_id=city_id)
    
    # Pagination
    paginator = Paginator(blood_banks, 20)  # Show 20 per page
    page = request.GET.get('page')
    
    try:
        blood_banks_page = paginator.page(page)
    except PageNotAnInteger:
        blood_banks_page = paginator.page(1)
    except EmptyPage:
        blood_banks_page = paginator.page(paginator.num_pages)
    
    context = {
        'blood_banks': blood_banks_page,
        'paginator': paginator,
        'page_obj': blood_banks_page,
        'cities': City.objects.all(),
    }
    return render(request, 'admin/blood-banks.html', context)


def blood_stock_list(request):
    """Paginated list of blood stock"""
    user = _get_current_user(request)
    if not user or not _role_is(user, 'admin'):
        return redirect('login')

    current_admin = _get_current_admin(user)

    if request.method == 'POST':
        action = request.POST.get('action')
        stock_id = request.POST.get('stock_id')

        if action == 'delete':
            stock = get_object_or_404(BloodStock, pk=stock_id)
            stock.delete()
            messages.success(request, "Stock row deleted.")
            return redirect('blood_bank:stock')

        if action in {'create', 'update'}:
            blood_bank = get_object_or_404(BloodBank, pk=request.POST.get('blood_bank'))
            blood_group = get_object_or_404(BloodGroup, pk=request.POST.get('blood_group'))

            if action == 'update':
                stock = get_object_or_404(BloodStock, pk=stock_id)
            else:
                stock = BloodStock.objects.filter(blood_bank=blood_bank, blood_group=blood_group).first() or BloodStock(admin=current_admin)

            stock.blood_bank = blood_bank
            stock.blood_group = blood_group
            stock.admin = current_admin
            stock.quantity = int(request.POST.get('quantity') or 0)
            stock.expiration_date = request.POST.get('expiration_date') or None
            try:
                stock.save()
                messages.success(request, "Blood stock saved.")
            except IntegrityError:
                messages.error(request, "A stock row for that blood bank and blood group already exists.")
            return redirect('blood_bank:stock')

    # Get filter parameters
    blood_group_id = request.GET.get('blood_group')
    blood_bank_id = request.GET.get('blood_bank')
    status_filter = request.GET.get('status')
    
    stocks = BloodStock.objects.select_related('blood_bank', 'blood_group').order_by('blood_bank__blood_bank_name', 'blood_group__blood_group_name')
    
    if blood_group_id:
        stocks = stocks.filter(blood_group_id=blood_group_id)
    
    if blood_bank_id:
        stocks = stocks.filter(blood_bank_id=blood_bank_id)
    
    # Pagination
    paginator = Paginator(stocks, 20)  # Show 20 per page
    page = request.GET.get('page')
    
    try:
        stocks_page = paginator.page(page)
    except PageNotAnInteger:
        stocks_page = paginator.page(1)
    except EmptyPage:
        stocks_page = paginator.page(paginator.num_pages)
    
    context = {
        'stocks': stocks_page,
        'paginator': paginator,
        'page_obj': stocks_page,
        'blood_groups': BloodGroup.objects.all(),
        'blood_banks': BloodBank.objects.all(),
        'total_units': stocks.aggregate(total=Sum('quantity'))['total'] or 0,
        'critical_count': stocks.filter(quantity__lte=10).count(),
        'watch_count': stocks.filter(quantity__gt=10, quantity__lte=30).count(),
        'healthy_count': stocks.filter(quantity__gt=30).count(),
    }
    return render(request, 'admin/stock.html', context)


def blood_requests_list(request):
    """Paginated list of blood requests"""
    user = _get_current_user(request)
    if not user or not _role_is(user, 'admin'):
        return redirect('login')

    current_admin = _get_current_admin(user)

    if request.method == 'POST':
        action = request.POST.get('action')
        request_id = request.POST.get('request_id')

        if action == 'delete':
            blood_request = get_object_or_404(BloodRequest, pk=request_id)
            blood_request.delete()
            messages.success(request, "Blood request deleted.")
            return redirect('blood_bank:requests')

        if action == 'update':
            blood_request = get_object_or_404(BloodRequest, pk=request_id)
            blood_request.blood_group = get_object_or_404(BloodGroup, pk=request.POST.get('blood_group'))
            blood_request.city, _ = City.objects.get_or_create(city_name=(request.POST.get('city') or '').strip() or 'Unknown')
            blood_request.admin = current_admin
            blood_request.urgency_level = request.POST.get('urgency_level')
            blood_request.status = request.POST.get('status')
            blood_request.message = request.POST.get('message', '').strip() or None
            blood_request.save()
            messages.success(request, "Blood request updated.")
            return redirect('blood_bank:requests')

    # Get filter parameters
    status = request.GET.get('status')
    urgency = request.GET.get('urgency')
    
    requests = BloodRequest.objects.select_related('finder', 'blood_group', 'city').all()
    
    if status:
        requests = requests.filter(status=status)
    
    if urgency:
        requests = requests.filter(urgency_level=urgency)
    
    # Pagination
    paginator = Paginator(requests, 20)  # Show 20 per page
    page = request.GET.get('page')
    
    try:
        requests_page = paginator.page(page)
    except PageNotAnInteger:
        requests_page = paginator.page(1)
    except EmptyPage:
        requests_page = paginator.page(paginator.num_pages)
    
    context = {
        'blood_requests': requests_page,
        'paginator': paginator,
        'page_obj': requests_page,
        'blood_groups': BloodGroup.objects.all(),
        'pending_count': requests.filter(status='pending').count(),
        'fulfilled_count': requests.filter(status='fulfilled').count(),
        'canceled_count': requests.filter(status='canceled').count(),
        'urgent_count': requests.filter(urgency_level='high', status='pending').count(),
    }
    return render(request, 'admin/requests.html', context)


def users_list(request):
    """Paginated list of users"""
    user = _get_current_user(request)
    if not user or not _role_is(user, 'admin'):
        return redirect('login')

    if request.method == 'POST':
        action = request.POST.get('action')
        user_id = request.POST.get('user_id')
        target_user = get_object_or_404(User, pk=user_id)

        if action == 'delete':
            try:
                target_user.delete()
                messages.success(request, "User deleted.")
            except ProtectedError:
                messages.error(request, "This user is linked to protected records and cannot be deleted.")
            return redirect('blood_bank:users')

        if action == 'update':
            new_role = request.POST.get('role')
            if new_role not in {'donor', 'finder'}:
                messages.error(request, "Users can only be assigned donor or finder roles here.")
                return redirect('blood_bank:users')

            target_user.name = request.POST.get('name', '').strip()
            target_user.email = request.POST.get('email', '').strip()
            target_user.phone = request.POST.get('phone', '').strip() or None
            target_user.gender = request.POST.get('gender') or None
            target_user.address = request.POST.get('address', '').strip() or None
            target_user.role = new_role
            try:
                target_user.save()
                _ensure_user_role_profile(target_user)
                messages.success(request, "User updated.")
            except IntegrityError:
                messages.error(request, "That email is already used by another user.")
            return redirect('blood_bank:users')
    
    # Get filter parameters
    role = request.GET.get('role')
    search = request.GET.get('search')
    
    users = User.objects.all().exclude(email='admin').order_by('name')
    
    if role:
        users = users.filter(role=role)
    
    if search:
        users = users.filter(
            Q(email__icontains=search) |
            Q(name__icontains=search) |
            Q(phone__icontains=search)
        )
    
    # Pagination
    paginator = Paginator(users, 20)  # Show 20 per page
    page = request.GET.get('page')
    
    try:
        users_page = paginator.page(page)
    except PageNotAnInteger:
        users_page = paginator.page(1)
    except EmptyPage:
        users_page = paginator.page(paginator.num_pages)
    
    context = {
        'users': users_page,
        'paginator': paginator,
        'page_obj': users_page,
    }
    return render(request, 'admin/users.html', context)
