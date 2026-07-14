import os
import django
import sys

# Set up Django environment
sys.path.append(r"c:\Users\cc\Desktop\Semester 04\WebTechnology\Project\Website")
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "lifedrop.settings")
django.setup()

from django.contrib.auth import login, get_user
from django.test import RequestFactory
from django.contrib.sessions.middleware import SessionMiddleware
from core.models import User

def run_diagnostics():
    print("Django setup completed successfully.")
    
    # 1. Fetch a user
    user = User.objects.first()
    if not user:
        print("No users found in database.")
        return
    print(f"Testing user: {user.name} ({user.email}), role: {user.role}")
    
    # 2. Simulate First Request (Login)
    factory = RequestFactory()
    request1 = factory.post('/login')
    
    # Add session middleware
    middleware = SessionMiddleware(lambda req: None)
    middleware.process_request(request1)
    request1.session.save()
    
    user.backend = 'django.contrib.auth.backends.ModelBackend'
    login(request1, user)
    request1.session.save()
    
    session_key = request1.session.session_key
    print(f"Login saved to session: {session_key}")
    print(f"Session data: {dict(request1.session.items())}")
    
    # 3. Simulate Second Request (Access Dashboard)
    request2 = factory.get('/dashboard')
    # Load the session using the session key
    request2.COOKIES[django.conf.settings.SESSION_COOKIE_NAME] = session_key
    middleware.process_request(request2)
    
    # Retrieve the user via django.contrib.auth.get_user
    retrieved_user = get_user(request2)
    print(f"Retrieved user from session: {retrieved_user}")
    print(f"Is retrieved user authenticated? {retrieved_user.is_authenticated}")

if __name__ == "__main__":
    run_diagnostics()
