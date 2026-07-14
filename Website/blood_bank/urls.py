from django.urls import path
from . import views

app_name = 'blood_bank'

urlpatterns = [
    path('dashboard/', views.blood_bank_dashboard, name='dashboard'),
    path('blood-banks/', views.blood_banks_list, name='blood_banks'),
    path('stock/', views.blood_stock_list, name='stock'),
    path('requests/', views.blood_requests_list, name='requests'),
    path('users/', views.users_list, name='users'),
]
