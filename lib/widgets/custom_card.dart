import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  final String title;

  const CustomCard({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Card(
      elevation: 4,
      margin: EdgeInsets.all(width > 600 ? 16 : 8),
      child: Padding(
        padding: EdgeInsets.all(width > 600 ? 24 : 12),
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontSize: width > 600 ? 24 : 16),
        ),
      ),
    );
  }
}
