import 'package:flutter/material.dart';
import 'package:netflix_clone/screens/MovieDetailsScreen.dart';
import 'package:netflix_clone/widgets/AllMoviesWidget.dart';
import '../models/movieModel.dart';

class Moviecardwidget extends StatelessWidget {
  final Future<List<movieModel>> moviesFuture;
  final String? headlineText;
  final String? language;
  final String? type;
  const Moviecardwidget({
    super.key,
    required this.moviesFuture,
    this.headlineText,
    this.language,
    this.type,
  });
  List<movieModel> filterMovies(List<movieModel> movies) {
    if (headlineText == null || language == null) return movies;
    return movies.where((movie) {
      final genreKeyword = headlineText!.toLowerCase();

      final matchesLanguage = movie.language
          .map((lang) => lang.toLowerCase())
          .contains(language!.toLowerCase());

      final matchesGenre = movie.genre
          .map((g) => g.toLowerCase())
          .any((g) => genreKeyword.contains(g) || g.contains(genreKeyword));

      final matchesType = movie.type.toLowerCase().contains(genreKeyword);

      final moviesAction =
          genreKeyword.contains("action") &&
          movie.genre.map((g) => g.toLowerCase()).contains("action");

      final comedyMovies = genreKeyword.contains("comedy");

      final scifi =
          genreKeyword.contains("Sci-Fi") &&
          movie.genre.map((g) => g.toLowerCase()).contains("Sci-Fi");
      ;

      if (comedyMovies) {
        return movie.genre
            .map((movie) => movie.toLowerCase())
            .contains("comedy");
      }
      final anime = genreKeyword.contains("anime");
      if (anime) {
        return movie.type.toLowerCase() == "anime" ||
            movie.genre.map((g) => g.toLowerCase()).contains("anime");
      }
      final popularMovies =
          genreKeyword.contains("popular") && movie.popularity > 60;

      final webSeries = genreKeyword.toLowerCase().contains("web series");
      if (webSeries) {
        return movie.type.toLowerCase() == "series";
      }
      return matchesLanguage ||
          matchesGenre ||
          matchesType ||
          moviesAction ||
          comedyMovies ||
          popularMovies ||
          webSeries ||
          scifi;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (headlineText != null) // only show headline if provided
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Row(
                children: [
                  Text(
                    headlineText!,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 7),
                  InkWell(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AllMoviesCardWidget(
                          movieName: headlineText.toString(),
                        ),
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),

          SizedBox(
            height: 220,
            child: FutureBuilder<List<movieModel>>(
              future: moviesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(color: Colors.red),
                  );
                }

                if (snapshot.hasError) {
                  return Center(
                    child: Text(
                      snapshot.error.toString(),
                      style: const TextStyle(color: Colors.white),
                    ),
                  );
                }

                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                    child: Text(
                      "No movies found",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                final movies = snapshot.data!;
                final filteredMovies = filterMovies(movies);

                if (filteredMovies.isEmpty) {
                  return const Center(
                    child: Text(
                      "No matching movies",
                      style: TextStyle(color: Colors.white),
                    ),
                  );
                }

                return ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: filteredMovies.length,
                  itemBuilder: (context, index) {
                    final movie = filteredMovies[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Column(
                        children: [
                          InkWell(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => MovieDetailsScreen(
                                  imageUrl: movie.imageUrl,
                                  title: movie.title,
                                  genre: movie.genre.isNotEmpty
                                      ? movie.genre[0]
                                      : "",
                                  rating: movie.rating,
                                  releaseYear: movie.releaseYear,
                                  popularity: movie.popularity,
                                  duration: movie.duration,
                                  description: movie.description,
                                  videoUrl: movie.videoUrl ?? "",
                                ),
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                movie.imageUrl,
                                height: 160,
                                width: 110,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    height: 160,
                                    width: 110,
                                    color: Colors.grey[800],
                                    child: const Icon(
                                      Icons.broken_image,
                                      color: Colors.white,
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            width: 110,
                            child: Text(
                              movie.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
