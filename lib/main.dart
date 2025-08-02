import 'package:flutter/material.dart';
import 'package:laptop_finder_mobile/features/bookmarks/data/bookmarks_provider.dart';
import 'package:provider/provider.dart';
import 'splash_screen.dart';

void main() async {
  runApp(
    ChangeNotifierProvider(
      create: (context) => BookmarksProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Laptop Friendly Places Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.amber),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
