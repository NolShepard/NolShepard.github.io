from django.views import generic

from .models import Movie


class IndexView(generic.ListView):
    template_name = "library/index.html"
    context_object_name = "all_movies_list"

    def get_queryset(self):
        """
        Return the last five published questions (not including those set to be
        published in the future).
        """
        return Movie.objects.all()
