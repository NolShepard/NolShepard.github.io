import os

from .base import *

DEBUG = False

SECRET_KEY = os.environ["NS_SECRET_KEY"]

ALLOWED_HOSTS = ["nolandshepard.com", "www.nolandshepard.com"]

CSRF_COOKIE_SECURE = True

SESSION_COOKIE_SECURE = True

# ManifestStaticFilesStorage is recommended in production, to prevent
# outdated JavaScript / CSS assets being served from cache
# (e.g. after a Wagtail upgrade).
# See https://docs.djangoproject.com/en/6.0/ref/contrib/staticfiles/#manifeststaticfilesstorage
STORAGES["staticfiles"]["BACKEND"] = (
    "django.contrib.staticfiles.storage.ManifestStaticFilesStorage"
)


try:
    from .local import *
except ImportError:
    pass
