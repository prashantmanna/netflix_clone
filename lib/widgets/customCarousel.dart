import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/MovieDetailsScreen.dart';

class Customcarousel extends StatelessWidget {
  final Future<List<movieModel>> movies;
  const Customcarousel({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width * 0.10,
      height: size.height * 0.33 < 300 ? 300 : size.height * 0.43,
      child: FutureBuilder(
        future: movies,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No movies available"));
          }

          final movieList = snapshot.data;

          return CarouselSlider.builder(
            itemCount: movieList!.length,
            itemBuilder: (context, index, realIndex) {
              final movie = movieList[index];
              CachedNetworkImage(imageUrl: movie.imageUrl);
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
                      popularity: movie.popularity,
                      duration: movie.duration,
                      description: movie.description,
                      videoUrl: movie.videoUrl ?? "",
                    ),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10),

                  child: CachedNetworkImage(
                    imageUrl: movie.imageUrl,
                    width: size.width,
                    height: size.height * 0.33 < 300 ? 300 : size.height,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              enlargeCenterPage: true,
              viewportFraction: 0.9,
              aspectRatio: 16 / 9,
              height: size.height * 0.33 < 300 ? 300 : size.height * 0.43,
              autoPlayInterval: Duration(seconds: 5),
              autoPlayAnimationDuration: Duration(milliseconds: 800),
              reverse: false,
            ),
          );
        },
      ),
    );
  }
}
