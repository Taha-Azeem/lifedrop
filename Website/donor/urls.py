from django.urls import path
from . import views

app_name = 'donor'

urlpatterns = [
    path('dashboard/', views.donor_dashboard, name='dashboard'),
    path('donation-history/', views.donation_history, name='donation_history'),
    path('profile/', views.donor_profile, name='profile'),
]
