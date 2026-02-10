import 'package:flutter/material.dart';

class CustomWatchListCard extends StatelessWidget {
  final IconData icons;
  final String title;
  final VoidCallback onTap;
  const CustomWatchListCard({
    super.key,
    required this.icons,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        IconButton(onPressed: onTap, icon: Icon(icons)),
        Text(title),
      ],
    );
  }
}
