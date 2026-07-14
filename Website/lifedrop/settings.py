from pathlib import Path

# Configure PyMySQL as Django's MySQL driver
import pymysql
pymysql.install_as_MySQLdb()

BASE_DIR = Path(__file__).resolve().parent.parent

SECRET_KEY = "django-insecure-lifedrop-development-key"
DEBUG = True
ALLOWED_HOSTS = []

INSTALLED_APPS = [
    # "django.contrib.admin",   # removed – creates django_admin_log table (not needed)
    "django.contrib.auth",
    "django.contrib.contenttypes",
    # "django.contrib.sessions",  # removed – using cookie-based sessions (no DB table)
    "django.contrib.messages",
    "django.contrib.staticfiles",
    "core",
    "donor",
    "finder",
    "blood_bank",
]

MIDDLEWARE = [
    "django.middleware.security.SecurityMiddleware",
    "django.contrib.sessions.middleware.SessionMiddleware",
    "django.middleware.common.CommonMiddleware",
    "django.middleware.csrf.CsrfViewMiddleware",
    "django.contrib.auth.middleware.AuthenticationMiddleware",
    "django.contrib.messages.middleware.MessageMiddleware",
    "django.middleware.clickjacking.XFrameOptionsMiddleware",
]

ROOT_URLCONF = "lifedrop.urls"

TEMPLATES = [
    {
        "BACKEND": "django.template.backends.django.DjangoTemplates",
        "DIRS": [BASE_DIR / "templates"],
        "APP_DIRS": True,
        "OPTIONS": {
            "context_processors": [
                "django.template.context_processors.debug",
                "django.template.context_processors.request",
                "django.contrib.auth.context_processors.auth",
                "django.contrib.messages.context_processors.messages",
            ],
        },
    },
]

WSGI_APPLICATION = "lifedrop.wsgi.application"

DATABASES = {
    "default": {
        "ENGINE": "django.db.backends.mysql",
        "NAME": "lifedrop",
        "USER": "root",
        "PASSWORD": "",
        "HOST": "127.0.0.1",
        "PORT": "3306",
        "OPTIONS": {
            "autocommit": True,
            "init_command": "SET sql_mode='STRICT_TRANS_TABLES'",
        },
    }
}

AUTH_PASSWORD_VALIDATORS = [
    {"NAME": "django.contrib.auth.password_validation.UserAttributeSimilarityValidator"},
    {"NAME": "django.contrib.auth.password_validation.MinimumLengthValidator"},
    {"NAME": "django.contrib.auth.password_validation.CommonPasswordValidator"},
    {"NAME": "django.contrib.auth.password_validation.NumericPasswordValidator"},
]

LANGUAGE_CODE = "en-us"
TIME_ZONE = "Asia/Karachi"
USE_I18N = True
USE_TZ = True

STATIC_URL = "/assets/"
STATICFILES_DIRS = [BASE_DIR / "assets"]

DEFAULT_AUTO_FIELD = "django.db.models.BigAutoField"

# Use custom User model
AUTH_USER_MODEL = "core.User"

# ── Session persistence ──────────────────────────────────────────────────────
# Use signed-cookie sessions: no django_session table in the database
SESSION_ENGINE = 'django.contrib.sessions.backends.signed_cookies'
# Do NOT expire the session when the browser closes
SESSION_EXPIRE_AT_BROWSER_CLOSE = False
# Keep session alive for 2 weeks (in seconds)
SESSION_COOKIE_AGE = 60 * 60 * 24 * 14  # 14 days
# Refresh the session cookie on every request so active users never get logged out
SESSION_SAVE_EVERY_REQUEST = True
