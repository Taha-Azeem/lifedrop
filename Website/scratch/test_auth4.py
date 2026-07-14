import os
import django
import sys

sys.path.append(r"c:\Users\cc\Desktop\Semester 04\WebTechnology\Project\Website")
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "lifedrop.settings")
django.setup()

from django.contrib.auth import login, get_user, load_backend
from django.test import RequestFactory
from django.contrib.sessions.middleware import SessionMiddleware
from core.models import User

# Dynamic patch of User.is_active to simulate the proposed change
User.is_active = property(lambda self: True)

def run_diagnostics():
    user = User.objects.first()
    if not user:
        print("No users found.")
        return
        
    print(f"Testing user: {user.name} ({user.email})")
    print(f"Patched user.is_active: {user.is_active}")
    
    # Check backend user_can_authenticate
    backend = load_backend('django.contrib.auth.backends.ModelBackend')
    print(f"user_can_authenticate after patch: {backend.user_can_authenticate(user)}")
    
    retrieved_user = backend.get_user(user.pk)
    print(f"backend.get_user returned: {retrieved_user}")
    
    # Let's test the full login and session retrieval
    factory = RequestFactory()
    request = factory.post('/login')
    
    middleware = SessionMiddleware(lambda req: None)
    middleware.process_request(request)
    request.session.save()
    
    user.backend = 'django.contrib.auth.backends.ModelBackend'
    login(request, user)
    request.session.save()
    
    session_key = request.session.session_key
    print(f"Login saved to session: {session_key}")
    
    # Simulate second request
    request2 = factory.get('/dashboard')
    request2.COOKIES[django.conf.settings.SESSION_COOKIE_NAME] = session_key
    middleware.process_request(request2)
    
    retrieved_user2 = get_user(request2)
    print(f"Retrieved user from session: {retrieved_user2}")
    print(f"Is retrieved user authenticated? {retrieved_user2.is_authenticated}")

if __name__ == "__main__":
    run_diagnostics()
