from django.contrib import admin
from .models import Movie, MovieCategory, MovieFormat, MovieProductionCompany, MovieType

admin.site.register(
    [Movie, MovieCategory, MovieFormat, MovieProductionCompany, MovieType]
)
