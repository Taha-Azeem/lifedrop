import os
import django
import sys
from django.utils import timezone

sys.path.append(r"c:\Users\cc\Desktop\Semester 04\WebTechnology\Project\Website")
os.environ.setdefault("DJANGO_SETTINGS_MODULE", "lifedrop.settings")
django.setup()

from core.models import User

def run_diagnostics():
    user = User.objects.first()
    if not user:
        print("No users found.")
        return
    
    print(f"Testing saving last_login for: {user.name}")
    try:
        user.last_login = timezone.now()
        user.save(update_fields=["last_login"])
        print("Successfully saved last_login!")
    except Exception as e:
        print(f"Failed to save last_login: {type(e).__name__}: {e}")

if __name__ == "__main__":
    run_diagnostics()
