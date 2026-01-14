import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/watchlist_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Anime Tracker',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/watchlist': (context) => const WatchlistScreen(),
      },
    );
  }
}
