import 'package:myappproject/src/model/upcoming_movie_model.dart';
import 'package:myappproject/src/pages/configs/app_route.dart';
import 'package:myappproject/src/services/network.dart';
import 'package:flutter/material.dart';

class UpcomingMoviePage extends StatefulWidget {
  const UpcomingMoviePage({super.key});

  @override
  State<UpcomingMoviePage> createState() => _UpcomingMoviePage();
}

class _UpcomingMoviePage extends State<UpcomingMoviePage> {
  Future<UpcomingMovieModel>? _upcomingMovieModel;
  @override
  void initState() {
    _upcomingMovieModel = NetworkService().getUpcomingMovieDio();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Movie')),
      body: Container(
        child: FutureBuilder(
          future: _upcomingMovieModel,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return ListView.builder(
                itemCount: snapshot.data?.results?.length,
                itemBuilder: (context, index) {
                  var movie = snapshot.data?.results?[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      onTap: (){
                        Navigator.pushNamed(context, AppRoute.movieDetail,arguments: movie);
                      },
                      trailing: Icon(Icons.more),
                      tileColor: index.isEven
                          ? Colors.deepOrange : Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      title: Row(
                        children: [
                          SizedBox(
                            width: 100,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Image.network(
                                'https://image.tmdb.org/t/p/w500'+
                                  (movie?.posterPath ?? ''),
                              ),
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    movie?.title ?? '',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20,
                                    ),
                                  ),

                                  Text(
                                    movie?.releaseDate?.year.toString() ?? '',
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            } else {
              return Center(child: CircularProgressIndicator());
            }
          },
        ),
      ),
    );
  }
} //end