from django.urls import path, include

from core import views

urlpatterns = [
    # Static pages
    path("", views.page, {"template_name": "index.html"}, name="home"),
    path("about", views.page, {"template_name": "about.html"}, name="about"),
    path("login", views.login_view, name="login"),
    path("register", views.register_view, name="register"),
    path("logout", views.logout_view, name="logout"),

    # API endpoints
    path("api/donors/", views.donor_directory_api, name="donor_directory_api"),
    path("api/update-availability/", views.update_availability_api, name="update_availability_api"),
    path("api/users/<int:user_id>/", views.user_detail_api, name="user_detail_api"),
    path("api/debug-session/", views.debug_session_view, name="debug_session"),
    
    # Admin routes
    path("admin/", include("blood_bank.urls")),
    
    # Donor routes
    path("donor/", include("donor.urls")),
    
    # Finder routes
    path("finder/", include("finder.urls")),
]

