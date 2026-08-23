from django.db import models


# Create your models here.
class MovieType(models.Model):
    movie_type = models.CharField(max_length=50, unique=True)

    def __str__(self) -> str:
        return self.movie_type


class MovieFormat(models.Model):
    movie_format = models.CharField(max_length=50, unique=True)

    def __str__(self) -> str:
        return self.movie_format


class MovieCategory(models.Model):
    movie_category = models.CharField(max_length=250, unique=True)

    def __str__(self) -> str:
        return self.movie_category


class MovieProductionCompany(models.Model):
    movie_producer = models.CharField(max_length=250, unique=True)

    def __str__(self) -> str:
        return self.movie_producer


class Movie(models.Model):
    title = models.CharField(max_length=500)
    date_released = models.DateTimeField(
        "date released", null=True, blank=True, default=None
    )
    movie_type = models.ForeignKey(MovieType, on_delete=models.DO_NOTHING)
    movie_format = models.ForeignKey(MovieFormat, on_delete=models.DO_NOTHING)
    movie_category = models.ForeignKey(
        MovieCategory, on_delete=models.SET_NULL, null=True, blank=True, default=None
    )
    production_company = models.ForeignKey(
        MovieProductionCompany,
        on_delete=models.SET_NULL,
        null=True,
        blank=True,
        default=None,
    )

    def __str__(self) -> str:
        return self.title
