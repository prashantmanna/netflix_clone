import 'package:flutter/material.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/MovieDetailsScreen.dart';
import 'package:netflix_clone/widgets/ComingSoonMovieWidget.dart';

class CustomWIdget extends StatelessWidget {
  const CustomWIdget({
    super.key,
    required this.moviesFuture,
    required this.headlineText,
  });

  final Future<List<movieModel>> moviesFuture;
  final String headlineText;

  List<movieModel> filterMovies(List<movieModel> movies) {
    if (headlineText == "Coming Soon") {
      return movies
          .where((movie) => movie.status.toLowerCase() == "upcoming")
          .toList();
    } else {
      return movies
          .where(
            (movie) =>
                movie.status.toLowerCase() == "released" &&
                movie.popularity > 80,
          )
          .toList();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: moviesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error loading movies"));
        }
        if (snapshot.data!.isEmpty || snapshot.data == null) {
          return Center(child: Text("No movies found"));
        }
        final movies = filterMovies(snapshot.data!);

        return ListView.builder(
          scrollDirection: Axis.vertical,
          itemCount: movies.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => MovieDetailsScreen(
                      imageUrl: movies[index].imageUrl,
                      title: movies[index].title,
                      releaseYear: movies[index].releaseYear,
                      genre: movies[index].genre[0],
                      rating: movies[index].rating,
                      duration: movies[index].duration,
                      popularity: movies[index].popularity,
                      description: movies[index].description,
                      videoUrl: movies[index].videoUrl ?? "",
                    ),
                  ),
                );
              },
              child: ComingSoonMovieWidget(
                imageUrl: movies[index].imageUrl,
                title: movies[index].title,
                releaseDate: movies[index].releaseDate.toString(),
                releaseMonth: movies[index].releaseMonth,
                releaseYear: movies[index].releaseYear.toString(),
                description: movies[index].description,
              ),
            );
          },
        );
      },
    );
  }
}
