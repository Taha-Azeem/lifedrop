import os
import django
import sys

sys.path.append(r"c:\Users\cc\Desktop\Semester 04\WebTechnology\Project\Website")
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "lifedrop.settings")
django.setup()

from django.conf import settings
settings.ALLOWED_HOSTS = ['*']

from django.test import Client
from core.models import User

# Apply the dynamic patch to check if it prevents errors
User.is_active = property(lambda self: True)

def run_diagnostics():
    user = User.objects.first()
    if not user:
        print("No users found.")
        return
    
    # We set password to plain text in DB, let's see if we can log in
    print(f"Attempting to log in as: {user.email} with password: {user.password}")
    
    client = Client()
    response = client.post('/login', {
        'email': user.email,
        'password': user.password,
        'role': user.role
    })
    
    print(f"Response status code: {response.status_code}")
    if response.status_code == 302:
        print(f"Redirected to: {response.url}")
        # Check session keys
        print(f"Session data: {dict(client.session.items())}")
    else:
        print("Login failed or returned non-302 status.")
        if hasattr(response, 'context') and response.context:
            print(f"Error in context: {response.context.get('error')}")

if __name__ == "__main__":
    run_diagnostics()
