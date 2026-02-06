import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/MovieDetailsScreen.dart';
import 'package:netflix_clone/services/api_services.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchscreenState();
}

class _SearchscreenState extends State<SearchScreen> {
  late Future<List<movieModel>> moviesFuture;
  // late Future<List<movieModel>> searchMovies;
  final controller = TextEditingController();

  @override
  void initState() {
    super.initState();

    moviesFuture = ApiServices().getMovies();

    controller.addListener(() {
      setState(() {
        if (controller.text.isEmpty) {
          moviesFuture = ApiServices().getMovies();
        } else {
          moviesFuture = ApiServices().getMoviesByName(controller.text);
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CupertinoSearchTextField(controller: controller),
            ),
            Expanded(
              child: RefreshIndicator(
                color: Colors.red,
                onRefresh: () => moviesFuture,
                child: FutureBuilder<List<movieModel>>(
                  future: controller.text.isEmpty
                      ? moviesFuture
                      : ApiServices().getMoviesByName(controller.text),
                  builder: (context, snapshot) {
                    final movies = snapshot.data ?? [];

                    if (movies.isEmpty) {
                      return Center(child: Text("No Movies Found"));
                    }

                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(child: const CircularProgressIndicator());
                    }

                    if (snapshot.hasError) {
                      return const Text("Error loading movies");
                    }

                    return GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            mainAxisSpacing: 10,
                            childAspectRatio: 0.5,
                            crossAxisSpacing: 10,
                          ),
                      itemCount: movies.length,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => MovieDetailsScreen(
                                      imageUrl: movies[index].imageUrl,
                                      description: movies[index].description,
                                      duration: movies[index].duration,
                                      genre: movies[index].genre[0],
                                      popularity: movies[index].popularity,
                                      rating: movies[index].rating,
                                      releaseYear: movies[index].releaseYear,
                                      title: movies[index].title,
                                      videoUrl: movies[index].videoUrl ?? "",
                                    ),
                                  ),
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadiusGeometry.circular(
                                    8,
                                  ),
                                  child: Image.network(
                                    movies[index].imageUrl,
                                    height: 200,
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Center(
                                        child: Container(
                                          height: 200,
                                          width: 160,
                                          color: Colors.grey,
                                          child: Icon(
                                            Icons.broken_image,
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                movies[index].title,
                                style: TextStyle(
                                  overflow: TextOverflow.ellipsis,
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
            ),
          ],
        ),
      ),
    );
  }
}
