import 'package:myappproject/src/pages/configs/app_route.dart';
import 'package:myappproject/src/pages/home/home_page.dart';
import 'package:myappproject/src/pages/info/info_page.dart';
import 'package:myappproject/src/pages/movie/upcoming_movie_page.dart';
import 'package:flutter/material.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: AppRoute().getAll,

      theme: ThemeData(
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.grey,
          foregroundColor: Colors.black,
        ),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
        primaryColor: Colors.green,
      ),

      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

