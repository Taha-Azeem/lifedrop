from django.urls import path
from . import views

app_name = 'finder'

urlpatterns = [
    path('dashboard/', views.finder_dashboard, name='dashboard'),
    path('create-request/', views.create_blood_request, name='create_request'),
    path('track-request/', views.track_requests, name='track_requests'),
    path('track-request/<int:request_id>/', views.track_request, name='track_request'),
]
