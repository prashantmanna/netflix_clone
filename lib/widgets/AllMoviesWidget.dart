import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/MovieDetailsScreen.dart';
import 'package:netflix_clone/services/api_services.dart';

class AllMoviesCardWidget extends StatefulWidget {
  const AllMoviesCardWidget({super.key});

  @override
  State<AllMoviesCardWidget> createState() => _AllMoviesCardWidgetState();
}

class _AllMoviesCardWidgetState extends State<AllMoviesCardWidget> {
  late Future<List<movieModel>> moviesFuture;

  @override
  void initState() {
    super.initState();
    moviesFuture = ApiServices().getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<movieModel>>(
      future: moviesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(child: Text("No movies found"));
        }
        if (snapshot.hasError) {
          return Center(child: Text("Error : ${snapshot.error}"));
        }

        final movies = snapshot.data;

        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.7,
          ),
          itemCount: movies!.length,
          itemBuilder: (context, index) {
            final movie = movies[index];
            return GestureDetector(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => MovieDetailsScreen(
                    imageUrl: movie.imageUrl,
                    title: movie.title,
                    releaseYear: movie.releaseYear,
                    genre: movie.genre[0],
                    rating: movie.rating,
                    duration: movie.duration,
                    popularity: movie.popularity,
                    description: movie.description,
                  ),
                ),
              ),
              child: SizedBox(
                height: 350,
                child: Column(
                  children: [
                    Expanded(
                      // let the image take available space
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          movie.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(
                                height: 160,
                                width: 110,
                                color: Colors.grey[800],
                                child: const Icon(
                                  Icons.broken_image,
                                  color: Colors.white,
                                ),
                              ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      movie.title,
                      maxLines: 1,

                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.poppins(
                        decoration: TextDecoration.none,
                        fontSize: 14,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
