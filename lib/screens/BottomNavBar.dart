import 'package:flutter/material.dart';
import 'package:netflix_clone/models/movieModel.dart';
import 'package:netflix_clone/screens/DashBoardScreen.dart';
import 'package:netflix_clone/screens/NewAndHotScreen.dart';
import 'package:netflix_clone/screens/SearchScreen.dart';

class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        bottomNavigationBar: Container(
          color: Colors.black,
          child: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.search), text: 'Search'),
              Tab(icon: Icon(Icons.photo_library_outlined), text: 'New & Hot'),
            ],
            indicatorColor: Colors.transparent,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
          ),
        ),
        body: TabBarView(
          children: [DashBoardScreen(), SearchScreen(), NewAndHotScreen()],
        ),
      ),
    );
  }
}
