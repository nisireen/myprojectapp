import 'package:myappproject/src/pages/configs/app_route.dart';
import 'package:myappproject/src/services/network.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      print('index = $_selectedIndex');

      switch (_selectedIndex) {
        case 0:
          Navigator.pushNamed(context, AppRoute.homeRoute);
          break;
        case 1:
          Navigator.pushNamed(context, AppRoute.infoRoute);
          break;
        case 2:
          Navigator.pushNamed(context, AppRoute.ucpomingMovieRoute);
          break;
        case 3:
          Navigator.pushNamed(context, AppRoute.my_widgetRoute);
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text('ThisApp Home', style: TextStyle(color: Colors.white)),
      ),
      drawer: CommonDrawer(),
      body: Column(
        children: [
          Image.asset(
            fit: BoxFit.cover,
            width: double.infinity,
            "assets/images/movie_times.jpg",
          ),
          Text(
            '\nMovie is comming',
            style: TextStyle(
              color: Colors.red,
              fontWeight: FontWeight.bold,
              fontSize: 25,
            ),
          ),
          SizedBox(height: 20),
          /*Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  //Navigator.pushNamed(context, AppRoute.ucpomingMovieRoute);
                NetworkService().getUpcomingMovieDio();
                },
                child: Container(
                  decoration: ShapeDecoration(
                    image: DecorationImage(
                      scale: 9,
                      image: AssetImage("assets/images/cinema.png"),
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
                        'Movie',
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
              GestureDetector(
                onTap: () {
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
                      'game',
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
          Expanded(
            child: GridView.count(
              padding: EdgeInsets.all(15),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              crossAxisCount: 3,
              children: [
                GestureDetector(onTap: (){
                  Navigator.pushNamed(context, AppRoute.infoRoute);
                },child: buildContainer('info', 'assets/images/cinema.png')),
                GestureDetector(onTap: (){
                  Navigator.pushNamed(context, AppRoute.ucpomingMovieRoute);
                },child: buildContainer('movie', 'assets/images/newspaper.png')),
                GestureDetector(onTap: (){
                  Navigator.pushNamed(context, AppRoute.gameRoute);
                },child: buildContainer('game', 'assets/images/newspaper.png')),
                GestureDetector(onTap: (){
                  Navigator.pushNamed(context, AppRoute.my_widgetRoute);
                },child: buildContainer('widget', 'assets/images/map.png')),
                
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'INFO'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'MOVIE'),
          BottomNavigationBarItem(icon: Icon(Icons.widgets), label: 'widget'),
        ],
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.blue,
        backgroundColor: Colors.black,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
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
}//end

class CommonDrawer extends StatelessWidget {
  const CommonDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            currentAccountPicture: CircleAvatar(
              radius: 10,
              backgroundImage: AssetImage('assets/images/028.PNG'),
            ),
            decoration: BoxDecoration(color: Colors.blue.shade900),
            accountName: Text(
              'Name: Nisireen',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(
              'Email: 664234028@parichat.skru.ac.th',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home, color: Colors.grey),
            title: Text('Homepage'),
            onTap: () {
              Navigator.pushNamed(context, 'home');
            },
          ),
          ListTile(
            leading: Icon(Icons.person, color: Colors.black),
            title: Text('My Info'),
            onTap: () {
              Navigator.pushNamed(context, 'info');
            },
          ),
          ListTile(
            leading: Icon(Icons.movie, color: Colors.black),
            title: Text('Movie'),
            onTap: () {
              Navigator.pushNamed(context, 'movie');
            },
          ),
          ListTile(
            leading: Icon(Icons.widgets, color: Colors.black),
            title: Text('Widget'),
            onTap: () {
              Navigator.pushNamed(context, AppRoute.my_widgetRoute);
            },
          ),
          Spacer(),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text('Logout'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
} //end class
