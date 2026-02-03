import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:netflix_clone/models/movieModel.dart';

import 'package:netflix_clone/services/api_services.dart';

import 'package:netflix_clone/widgets/CustomWIdget.dart';

class NewAndHotScreen extends StatefulWidget {
  const NewAndHotScreen({super.key});

  @override
  State<NewAndHotScreen> createState() => _NewAndHotScreenState();
}

class _NewAndHotScreenState extends State<NewAndHotScreen> {
  late Future<List<movieModel>> moviesFuture;

  @override
  void initState() {
    super.initState();
    moviesFuture = ApiServices().getMovies();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,

      child: SafeArea(
        child: Scaffold(
          appBar: AppBar(
            elevation: 0,
            title: Text(
              "New & Hot",
              style: GoogleFonts.poppins(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.cast, color: Colors.white),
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
            bottom: TabBar(
              isScrollable: false,
              // padding: EdgeInsets.all(10),
              dividerColor: Colors.transparent,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.white,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.white,
              ),
              tabs: [
                Tab(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      "  🍿 Coming Soon  ",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                Tab(
                  child: Text(
                    "👀 Everyone's Watching ",
                    style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              CustomWIdget(
                moviesFuture: moviesFuture,
                headlineText: "Coming Soon",
              ),
              CustomWIdget(
                moviesFuture: moviesFuture,
                headlineText: "Everyone's Watching",
              ),
            ],
          ),
        ),
      ),
    );
  }
}
