import os
import django
import sys

sys.path.append(r"c:\Users\cc\Desktop\Semester 04\WebTechnology\Project\Website")
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "lifedrop.settings")
django.setup()

from django.contrib.auth import load_backend
from core.models import User

def run_diagnostics():
    user = User.objects.first()
    if not user:
        print("No users found.")
        return
        
    print(f"User PK: {user.pk}")
    print(f"Password field: {repr(user.password)}")
    print(f"is_active: {user.is_active}")
    
    backend = load_backend('django.contrib.auth.backends.ModelBackend')
    retrieved_user = backend.get_user(user.pk)
    print(f"backend.get_user returned: {retrieved_user}")
    
    if retrieved_user:
        # Check session auth hash
        hash_from_db = retrieved_user.get_session_auth_hash()
        print(f"Hash from DB user: {hash_from_db}")
    else:
        print("Backend returned None! Let's check why.")
        try:
            u = User.objects.get(pk=user.pk)
            print("Successfully fetched from DB.")
            print(f"user_can_authenticate: {backend.user_can_authenticate(u)}")
        except Exception as e:
            print(f"Error checking backend: {e}")

if __name__ == "__main__":
    run_diagnostics()
