import 'package:flutter/material.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/SearchScreen.dart';
import 'package:netflix_clone/screens/WishListScreen.dart';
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
        backgroundColor: Colors.black,
        centerTitle: false, // VERY important
        titleSpacing: 8, // controls left padding
        title: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Image.asset(
              'assets/movissh.png',
              height: 100,
              width: 120,
              fit: BoxFit.cover, // you control height freely
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => SearchScreen()),
              );
            },
          ),
          SizedBox(width: 10),
          InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => WishListScreen()),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(6.0),
              child: Container(color: Colors.blue, height: 25, width: 25),
            ),
          ),
          SizedBox(width: 10),
        ],
      ),

      body: RefreshIndicator(
        color: Colors.red,
        backgroundColor: Colors.black,
        onRefresh: () => moviesFuture,
        child: ListView(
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
              type: "series",
            ),
            Moviecardwidget(
              moviesFuture: moviesFuture,
              headlineText: "Comedy Movies",
              language: "English",
            ),
            Moviecardwidget(
              moviesFuture: moviesFuture,
              headlineText: "Thriller Movies",
            ),
            Moviecardwidget(
              moviesFuture: moviesFuture,
              headlineText: "Action Movies",
              language: "English",
            ),
          ],
        ),
      ),
    );
  }
}
