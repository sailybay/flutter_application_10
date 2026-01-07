import 'package:flutter/material.dart';
import 'widgets/custom_card.dart';

class HomeScreen extends StatelessWidget {
  final bool isDark;
  final VoidCallback onThemeChanged;

  const HomeScreen({
    required this.isDark,
    required this.onThemeChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text('Adaptive Theme Demo'),
        actions: [
          IconButton(
            icon: Icon(isDark ? Icons.dark_mode : Icons.light_mode),
            onPressed: onThemeChanged,
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(width > 600 ? 32 : 16),
        child: width > 600
            ? Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(child: CustomCard(title: 'Card 1')),
                  SizedBox(width: 20),
                  Expanded(child: CustomCard(title: 'Card 2')),
                ],
              )
            : Column(
                children: [
                  CustomCard(title: 'Card 1'),
                  SizedBox(height: 16),
                  CustomCard(title: 'Card 2'),
                ],
              ),
      ),
    );
  }
}
