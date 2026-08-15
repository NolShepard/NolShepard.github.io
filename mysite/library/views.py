from django.views import generic

from .models import Movie


class IndexView(generic.ListView):
    template_name = "library/movies.html"
    context_object_name = "all_movies_list"

    def get_queryset(self):
        return list(
            Movie.objects.values(
                "title",
                "movie_type__movie_type",
                "movie_format__movie_format",
                "movie_category__movie_category",
                "production_company__movie_producer",
            )
        )
