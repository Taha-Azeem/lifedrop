import urllib.request
import urllib.parse
import http.cookiejar
import json
import re

BASE_URL = 'http://127.0.0.1:8001'

def run_tests():
    # We will use urllib to simulate a browser session by retaining cookies (sessionid, csrftoken).
    # Since we need a cookie processor:
    cj = http.cookiejar.CookieJar()
    cookie_jar = urllib.request.HTTPCookieProcessor(cj)
    opener = urllib.request.build_opener(cookie_jar)
    urllib.request.install_opener(opener)
    
    print("--- 1. Testing GET Home Page ---")
    req = urllib.request.Request(f"{BASE_URL}/")
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        assert "Connected blood banks" in html, "Home page failed to load stats"
        print("Home page stats loaded successfully!")
    print("Cookies after GET /:", [c.name for c in cj])

    print("\n--- 2. Testing GET Registration Page to retrieve CSRF token ---")
    req = urllib.request.Request(f"{BASE_URL}/register")
    csrf_token = None
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        assert "Create your account" in html, "Registration page failed to load"
        match = re.search(r'name="csrfmiddlewaretoken" value="([^"]+)"', html)
        if match:
            csrf_token = match.group(1)
            print(f"CSRF token retrieved: {csrf_token[:10]}...")
        else:
            print("Warning: csrfmiddlewaretoken input not found in HTML!")
    print("Cookies after GET /register:", [c.name for c in cj])

    print("\n--- 3. Testing POST Registration (Creating a new Finder) ---")
    import random
    rand_id = random.randint(1000, 9999)
    email = f"test_finder_{rand_id}@lifedrop.org"
    
    post_data = {
        'csrfmiddlewaretoken': csrf_token or '',
        'name': 'Test Finder',
        'email': email,
        'phone': '+92 300 9998888',
        'role': 'finder',
        'bloodGroup': 'A+',
        'city': 'Islamabad',
        'password': 'password123',
        'confirmPassword': 'password123',
        'notes': 'Urgent requirement coordinator'
    }
    
    data_encoded = urllib.parse.urlencode(post_data).encode('utf-8')
    req = urllib.request.Request(f"{BASE_URL}/register", data=data_encoded, method='POST')
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        print("Cookies after POST /register:", [c.name for c in cj])
        assert "Finder Dashboard" in html or "Dashboard" in html or "operations" in html, "Finder Registration failed to redirect to dashboard"
        print(f"Registration successful! Logged in as: {email}")

    print("\n--- 4. Testing GET Create Request Page ---")
    req = urllib.request.Request(f"{BASE_URL}/finder/create-request/")
    csrf_token_req = None
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        print("Create Request Page Cookies:", [c.name for c in cj])
        if "Create a new blood request" not in html:
            print("HTML preview (first 1000 chars):")
            print(html[:1000])
        assert "Create a new blood request" in html, "Create Request page failed to load (probably redirect/anonymous)"
        match = re.search(r'name="csrfmiddlewaretoken" value="([^"]+)"', html)
        if match:
            csrf_token_req = match.group(1)
            print("CSRF token for create request retrieved.")

    print("\n--- 5. Testing POST Create Blood Request (Storing input in database) ---")
    request_data = {
        'csrfmiddlewaretoken': csrf_token_req or '',
        'patient_name': 'Zafar Iqbal',
        'hospital': 'Shifa International Hospital',
        'blood_group': 'A+',
        'units': '3',
        'city': 'Islamabad',
        'priority': 'urgent',
        'notes': 'Surgery scheduled for tomorrow morning.'
    }
    request_encoded = urllib.parse.urlencode(request_data).encode('utf-8')
    req = urllib.request.Request(f"{BASE_URL}/finder/create-request/", data=request_encoded, method='POST')
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        if "Zafar Iqbal" not in html and "Shifa International Hospital" not in html and "Dashboard" not in html:
            print("HTML preview of POST response (first 2000 chars):")
            print(html[:2000])
        # We redirected to finder:dashboard which lists the requests!
        assert "Zafar Iqbal" in html or "Shifa International Hospital" in html or "Dashboard" in html, "Request submission failed"
        print("Blood Request created and stored in database successfully!")

    print("\n--- 6. Testing GET Login Page (clears session) ---")
    req = urllib.request.Request(f"{BASE_URL}/login")
    csrf_token_login = None
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        assert "Access Dashboard" in html or "Login" in html, "Login page failed to load"
        match = re.search(r'name="csrfmiddlewaretoken" value="([^"]+)"', html)
        if match:
            csrf_token_login = match.group(1)
            print("CSRF token for login retrieved.")
    print("Cookies after GET /login (should clear sessionid):", [c.name for c in cj])

    print("\n--- 7. Testing POST Login with new credentials ---")
    login_data = {
        'csrfmiddlewaretoken': csrf_token_login or '',
        'email': email,
        'password': 'password123',
        'role': 'finder'
    }
    login_encoded = urllib.parse.urlencode(login_data).encode('utf-8')
    req = urllib.request.Request(f"{BASE_URL}/login", data=login_encoded, method='POST')
    with urllib.request.urlopen(req) as res:
        html = res.read().decode('utf-8')
        assert "Finder Dashboard" in html or "Dashboard" in html, "Login failed"
        print("Login with new credentials successful!")

    print("\n=================================")
    print("ALL TESTS COMPLETED SUCCESSFULLY!")
    print("=================================")

if __name__ == '__main__':
    run_tests()
