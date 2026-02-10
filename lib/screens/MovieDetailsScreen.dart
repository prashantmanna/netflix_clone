import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/MoviePlayer.dart';
import 'package:netflix_clone/services/api_services.dart';
import 'package:netflix_clone/widgets/AllMoviesWidget.dart';
import 'package:netflix_clone/widgets/CustomWatchListCard.dart';
import 'package:netflix_clone/widgets/movieCardWidget.dart';
import 'package:share_plus/share_plus.dart';

class MovieDetailsScreen extends StatefulWidget {
  final String imageUrl;
  final String title;
  final int releaseYear;
  final String genre;
  final double rating;
  final String duration;
  final int popularity;
  final String description;
  final String videoUrl;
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
    required this.videoUrl,
  });

  @override
  State<MovieDetailsScreen> createState() => _MovieDetailsScreenState();
}

class _MovieDetailsScreenState extends State<MovieDetailsScreen> {
  late Future<List<movieModel>> moviesFuture;
  bool isLiked = false;
  // bool isNotLiked = false;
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.63,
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
                    child: InkWell(
                      onTap: () => setState(() {
                        isLiked = !isLiked;
                      }),
                      child: Icon(
                        isLiked
                            ? CupertinoIcons.heart
                            : CupertinoIcons.heart_fill,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // Movie title

                  // Horizontal list of tags/years
                  Positioned(
                    bottom: 150,
                    left: 0,
                    right: 0,
                    child: SizedBox(
                      height: 40,
                      child: Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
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
                  Positioned(
                    top: MediaQuery.of(context).size.height * 0.51,
                    left: 20,
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              MoviePlayer(videoUrl: widget.videoUrl),
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        maximumSize: Size(
                          MediaQuery.of(context).size.width * 0.9,
                          50,
                        ),
                        minimumSize: Size(
                          MediaQuery.of(context).size.width * 0.9,
                          50,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.play_arrow_sharp,
                            size: 20,
                            color: Colors.black,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Watch From Beginning",
                            style: GoogleFonts.poppins(color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 5,
                    left: 20,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[800],
                        maximumSize: Size(
                          MediaQuery.of(context).size.width * 0.9,
                          50,
                        ),
                        minimumSize: Size(
                          MediaQuery.of(context).size.width * 0.9,
                          50,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.file_download_sharp,
                            size: 20,
                            color: Colors.white,
                          ),
                          SizedBox(width: 10),
                          Text(
                            "Download",
                            style: GoogleFonts.poppins(color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomWatchListCard(
                  icons: Icons.add,
                  title: "WatchList",
                  onTap: () => Get.snackbar(
                    "Added to Wishlist",
                    widget.title,
                    backgroundColor: Colors.deepPurpleAccent,
                    colorText: Colors.white,
                  ),
                ),
                CustomWatchListCard(
                  onTap: () => setState(() {
                    isLiked = !isLiked;
                  }),
                  icons: isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                  title: "Like",
                ),
                CustomWatchListCard(
                  onTap: () => setState(() {
                    isLiked = !isLiked;
                  }),
                  icons: isLiked ? Icons.thumb_down_outlined : Icons.thumb_down,
                  title: "Not for Me",
                ),
                CustomWatchListCard(
                  icons: Icons.share,
                  title: "Share",
                  onTap: () async {
                    final video = widget.videoUrl;
                    await Share.share(video);
                  },
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  letterSpacing: 1,
                  wordSpacing: 1,
                ),
                widget.description,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  letterSpacing: 1,
                  wordSpacing: 1,
                ),
                widget.genre,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  letterSpacing: 1,
                  wordSpacing: 1,
                ),
                "IMDB's Rating: " + widget.rating.toString(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  letterSpacing: 1,
                  wordSpacing: 1,
                ),
                widget.releaseYear.toString() + " " + widget.duration,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                  letterSpacing: 1,
                  wordSpacing: 1,
                ),
                "Popularity: " + widget.popularity.toString(),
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
                          builder: (context) =>
                              AllMoviesCardWidget(movieName: ""),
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
