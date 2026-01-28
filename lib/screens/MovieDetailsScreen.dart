import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/services/api_services.dart';
import 'package:netflix_clone/widgets/AllMoviesWidget.dart';
import 'package:netflix_clone/widgets/movieCardWidget.dart';

class MovieDetailsScreen extends StatefulWidget {
  final String imageUrl;
  final String title;
  final int releaseYear;
  final String genre;
  final double rating;
  final String duration;
  final int popularity;
  final String description;
  const MovieDetailsScreen({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.releaseYear,
    required this.genre,
    required this.rating,
    required this.duration,
    required this.popularity,
    required this.description,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  late Future<List<movieModel>> moviesFuture;
  @override
  void initState() {
    super.initState();
    moviesFuture = ApiServices().getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.5,
              child: Stack(
                children: [
                  // Gradient background

                  // Movie poster image
                  Container(
                    height: MediaQuery.of(context).size.height * 0.5,
                    width: MediaQuery.of(context).size.width,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10),
                      ),
                      child: Image.network(widget.imageUrl, fit: BoxFit.cover),
                    ),
                  ),

                  // Back button
                  Positioned(
                    left: 10,
                    top: 30,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      child: Icon(
                        CupertinoIcons.arrow_left_circle,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // Favorite button
                  Positioned(
                    right: 10,
                    top: 35,
                    child: Icon(
                      CupertinoIcons.heart,
                      size: 30,
                      color: Colors.white,
                    ),
                  ),

                  // Movie title

                  // Horizontal list of tags/years
                  Positioned(
                    bottom: 20,
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      height: 40,
                      child: Expanded(
                        child: Row(
                          children: [
                            SizedBox(width: 5),
                            Chip(label: Text(widget.genre)),
                            SizedBox(width: 5),
                            Chip(label: Text(widget.rating.toString())),
                            SizedBox(width: 5),
                            Chip(label: Text(widget.releaseYear.toString())),
                            SizedBox(width: 5),
                            Chip(label: Text(widget.popularity.toString())),
                            SizedBox(width: 5),
                            Chip(label: Text(widget.duration.toString())),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  letterSpacing: 1,
                  wordSpacing: 1,
                ),
                widget.description,
              ),
            ),
            Container(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.blueAccent,
                      ),
                      "More Like This",
                    ),
                    InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AllMoviesCardWidget(),
                        ),
                      ),
                      child: Text(
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 18,
                          color: Colors.blueAccent,
                        ),
                        "See All",
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Moviecardwidget(moviesFuture: moviesFuture),
          ],
        ),
      ),
    );
  }
}
