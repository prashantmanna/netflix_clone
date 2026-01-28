import 'package:flutter/material.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/services/api_services.dart';
import 'package:netflix_clone/widgets/customCarousel.dart';
import 'package:netflix_clone/widgets/movieCardWidget.dart';

class DashBoardScreen extends StatefulWidget {
  const DashBoardScreen({super.key});

  @override
  State<DashBoardScreen> createState() => _DashBoardScreenState();
}

class _DashBoardScreenState extends State<DashBoardScreen> {
  late Future<List<movieModel>> moviesFuture;

  @override
  void initState() {
    super.initState();
    moviesFuture = ApiServices().getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Image.asset('assets/logo.png', height: 50, width: 120),
        backgroundColor: Colors.black,
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white),
            onPressed: () {
              // Action for search button
            },
          ),
          SizedBox(width: 10),
          InkWell(
            onTap: () => {},
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6.0),
              child: Container(color: Colors.blue, height: 25, width: 25),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),

      body: ListView(
        children: [
          Customcarousel(movies: moviesFuture),
          Moviecardwidget(
            moviesFuture: moviesFuture,
            headlineText: "Hindi Movies",
            language: "Hindi",
          ),

          Moviecardwidget(
            moviesFuture: moviesFuture,
            headlineText: "Hollywood Movies",
            language: "English",
          ),
          Moviecardwidget(
            moviesFuture: moviesFuture,
            headlineText: "Popular Movies",
            language: "",
          ),
          Moviecardwidget(
            moviesFuture: moviesFuture,
            headlineText: "Web Series",
            language: "English",
          ),
          Moviecardwidget(
            moviesFuture: moviesFuture,
            headlineText: "Comedy Movies",
            language: "English",
          ),
          Moviecardwidget(
            moviesFuture: moviesFuture,
            headlineText: "Action Movies",
            language: "English",
          ),
        ],
      ),
    );
  }
}
