import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/state_manager.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/MoviePlayer.dart';
import 'package:netflix_clone/services/api_services.dart';
import 'package:video_player/video_player.dart';

class WishListScreen extends StatefulWidget {
  const WishListScreen({super.key});

  @override
  State<WishListScreen> createState() => _WishListScreenState();
}

class _WishListScreenState extends State<WishListScreen> {
  late Future<List<movieModel>> movies;

  @override
  void initState() {
    super.initState();
    movies = ApiServices().getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            actions: [
              const SizedBox(width: 10),
              IconButton(
                icon: const Icon(Icons.settings, color: Colors.white),
                onPressed: () {},
              ),
              const SizedBox(width: 10),
            ],
            elevation: 0,
            title: const Text(
              "Prashant",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            bottom: const TabBar(
              isScrollable: false,
              tabs: [
                Tab(
                  child: Text(
                    "WatchList",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    "Movies",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              const Center(
                child: Text(
                  "Browse Movies and add to your WatchList",
                  style: TextStyle(color: Colors.white),
                ),
              ),
              FutureBuilder<List<movieModel>>(
                future: movies,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text("Error: ${snapshot.error}"));
                  } else if (snapshot.hasData) {
                    final moviesList = snapshot.data!;
                    return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.builder(
                        itemCount: moviesList.length,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: Stack(
                                    children: [
                                      CachedNetworkImage(
                                        imageUrl: moviesList[index].imageUrl,
                                        height: 100,
                                        width: 70,
                                        fit: BoxFit.cover,
                                      ),
                                      Positioned(
                                        bottom: 0,
                                        right: 0,
                                        child: IconButton(
                                          icon: Icon(
                                            Icons.play_circle_fill,
                                            color: Colors.white70,
                                            size: 24,
                                          ),
                                          onPressed: () {
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    MoviePlayer(
                                                      videoUrl:
                                                          moviesList[index]
                                                              .videoUrl ??
                                                          "",
                                                    ),
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        moviesList[index].title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 16,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                      Text(
                                        moviesList[index].releaseYear
                                            .toString(),
                                        style: const TextStyle(
                                          color: Colors.white70,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Icon(Icons.add, size: 20, color: Colors.white),
                              ],
                            ),
                          );
                        },
                      ),
                    );
                  } else {
                    return const Center(child: Text("No movies found"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
