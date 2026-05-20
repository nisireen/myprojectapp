import 'package:myappproject/src/pages/configs/app_route.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

class MyWidget extends StatelessWidget {
  MyWidget({super.key});

  final List<String> images = [
    'https://images.unsplash.com/photo-1586902279476-3244d8d18285?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=crop&w=2850&q=80',
    'https://images.unsplash.com/photo-1586943101559-4cdcf86a6f87?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=crop&w=1556&q=80',
    'https://images.unsplash.com/photo-1586951144438-26d4e072b891?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=crop&w=1650&q=80',
    'https://images.unsplash.com/photo-1586953983027-d7508a64f4bb?ixlib=rb-1.2.1&ixid=eyJhcHBfaWQiOjEyMDd9&auto=format&fit=crop&w=1650&q=80',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoute.ucpomingMovieRoute);
            },
            icon: Icon(Icons.movie),
          ),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRoute.infoRoute);
            },
            icon: Icon(Icons.search),
          ),
        ],

        title: Text('My Widget'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 25),
            /*Text(
              'All widgets',
              style: TextStyle(
                fontFamily: 'SourceSans3',
                color: Colors.blueGrey,
                fontWeight: FontWeight.bold,
                fontSize: 30,
              ),
            ),*/
            // text
            Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text("My widget"),
              decoration: BoxDecoration(
                color: Colors.blueAccent,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            SizedBox(height: 25),
            /*Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: (){
                    Navigator.pushNamed(context, AppRoute.ucpomingMovieRoute);
                  },
                  child: buildContainer('movie','assets/images/cinema.png'),

                ),
                GestureDetector(
                  onTap: (){
                    Navigator.pushNamed(context, AppRoute.my_widgetRoute);
                  },
                  child: Container(
                    decoration: ShapeDecoration(
                      image: DecorationImage(
                        scale: 9,
                        image: AssetImage("assets/images/newspaper.png"),
                      ),
                      color: Colors.blueGrey,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          'newspaper',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    width: 90,
                    height: 90,
                  ),
                ),
                Container(
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      scale: 9,
                      image: AssetImage("assets/images/map.png"),
                    ),
                    color: Colors.blueGrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'map',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  width: 90,
                  height: 90,
                ),
              ],
            ),*/
            // GridView.count(crossAxisCount: 2,
            //   children: [
            //     buildContainer('Movie', 'assets/images/cinema.png'),
            //     buildContainer('Movie', 'assets/images/cinema.png'),
            //     buildContainer('Movie', 'assets/images/cinema.png'),
            //     buildContainer('Movie', 'assets/images/cinema.png'),
            //     buildContainer('Movie', 'assets/images/cinema.png'),
            //
            // ],),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoute.ucpomingMovieRoute);
                  },
                  child: buildContainer("Movie",'assets/images/cinema.png'),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoute.my_widgetRoute);
                  },
                  child: buildContainer('News', 'assets/images/newspaper.png'),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushNamed(context, AppRoute.gameRoute);
                  },
                  child: buildContainer("game", 'assets/images/map.png'),
                ),
              ],
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Slidable(
                startActionPane: ActionPane(
                  motion: DrawerMotion(),
                  children: [
                    SlidableAction(
                      icon: Icons.info,
                      label: 'Info',
                      backgroundColor: Colors.grey,
                      onPressed: (context) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Click and View')),
                        );
                        Navigator.pushNamed(context, AppRoute.infoRoute);
                      },
                    ),
                  ],
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/cinema.png'),
                  ),
                  title: Text('Movie is comming soon...'),
                  subtitle: Text(' Slide to see more detail...'),
                  trailing: Icon(Icons.more, color: Colors.deepOrangeAccent),
                  tileColor: Colors.blueGrey.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
                  ),
                ),
                endActionPane: ActionPane(
                  motion: StretchMotion(),
                  children: [
                    SlidableAction(
                      icon: Icons.share,
                      label: 'Share',
                      backgroundColor: Colors.grey,
                      onPressed: (context) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Click and View')),
                        );
                        Navigator.pushNamed(context, AppRoute.infoRoute);
                      },
                    ),
                    SlidableAction(
                      icon: Icons.delete,
                      label: 'Delete',
                      backgroundColor: Colors.grey,
                      onPressed: (context) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Click and View')),
                        );
                        Navigator.pushNamed(context, AppRoute.infoRoute);
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Slidable(
                startActionPane: ActionPane(
                  motion: DrawerMotion(),
                  children: [
                    SlidableAction(
                      icon: Icons.info,
                      label: 'Info',
                      backgroundColor: Colors.grey,
                      onPressed: (context) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Click and View')),
                        );
                        Navigator.pushNamed(context, AppRoute.infoRoute);
                      },
                    ),
                  ],
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage('assets/images/map.png'),
                  ),
                  title: Text('Movie is comming soon...'),
                  subtitle: Text(' Slide to see more detail...'),
                  trailing: Icon(Icons.more, color: Colors.deepOrangeAccent),
                  tileColor: Colors.blueGrey.shade100,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.all(Radius.circular(10)),
                  ),
                ),
                endActionPane: ActionPane(
                  motion: StretchMotion(),
                  children: [
                    SlidableAction(
                      icon: Icons.share,
                      label: 'Share',
                      backgroundColor: Colors.grey,
                      onPressed: (context) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Click and View')),
                        );
                        Navigator.pushNamed(context, AppRoute.infoRoute);
                      },
                    ),
                    SlidableAction(
                      icon: Icons.delete,
                      label: 'Delete',
                      backgroundColor: Colors.grey,
                      onPressed: (context) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Click and View')),
                        );
                        Navigator.pushNamed(context, AppRoute.infoRoute);
                      },
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Card(
                color: Colors.white12,
                child: ExpansionTile(
                  children: [
                    Image(
                      width: 150,
                      height: 150,
                      image: AssetImage('assets/images/movie_times.jpg'),
                    ),
                    Text('Text'),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(onPressed: () {}, child: Text('Share')),
                        TextButton(onPressed: () {}, child: Text('Like')),
                      ],
                    ),
                  ],
                  title: Text('It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters',),
                  subtitle: Text('ย่อ/ขยาย'),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Card(
                color: Colors.grey,
                child: Column(
                  children: [
                    ClipRRect(
                      child: Image.asset('assets/images/leaf.jpg'),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    Text(
                      'It is a long established fact that a reader will be distracted by the readable content of a page when looking at its layout. The point of using Lorem Ipsum is that it has a more-or-less normal distribution of letters, as opposed to using',
                    ),
                  ],
                ),
              ),
            ),

            CarouselSlider.builder(
              itemCount: images.length,
              options: CarouselOptions(
                autoPlay: true,
                aspectRatio: 2.0,
                enlargeCenterPage: true,
              ),
              itemBuilder: (context, index, realIdx) {
                return Container(
                  child: Center(
                    child: Image.network(
                      images[index],
                      fit: BoxFit.cover,
                      width: 1000,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Container buildContainer(String name,String imgPath) {
    return Container(
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      scale: 9,
                      image: AssetImage(imgPath),
                    ),
                    color: Colors.blueGrey,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        name,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  width: 90,
                  height: 90,
                );
  }
}
