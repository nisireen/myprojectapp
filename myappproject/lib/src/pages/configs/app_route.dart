import 'package:flutter/cupertino.dart';
import 'package:myappproject/src/game/game_management_page.dart';
import 'package:myappproject/src/game/game_page.dart';
import 'package:myappproject/src/pages/home/home_page.dart';
import 'package:myappproject/src/pages/home/my_widget.dart';
import 'package:myappproject/src/pages/info/info_page.dart';
import 'package:myappproject/src/pages/movie/movie_detail_page.dart';
import 'package:myappproject/src/pages/movie/upcoming_movie_page.dart';
import 'package:myappproject/src/pages/movie/video_page.dart';

class AppRoute {
  static const homeRoute = "home";
  static const infoRoute = "info";
  static const ucpomingMovieRoute = "movie";
  static const my_widgetRoute = "widget"; 
  static const movieDetail = 'detail';
  static const videoPage = 'video';
  static const gameRoute = 'game' ;
  static const gameManage = 'gm' ;


  final _route = <String, WidgetBuilder>{
    homeRoute: (context) => HomePage(),
    infoRoute: (context) => InfoPage(),
    ucpomingMovieRoute: (context) => UpcomingMoviePage(),
    my_widgetRoute: (context) => MyWidget(),
    movieDetail: (context) => MovieDetailPage(),
    videoPage: (context) => VideoPage(),
    gameRoute : (context) => GamePage(),
    gameManage : (context) => GameManagementPage(),


  };

  get getAll => _route;
}