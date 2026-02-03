import 'package:flutter/material.dart';

class CustomWatchListCard extends StatelessWidget {
  final IconData icons;
  final String title;
  const CustomWatchListCard({
    super.key,
    required this.icons,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(onPressed: () {}, icon: Icon(icons)),
        Text(title),
      ],
    );
  }
}
