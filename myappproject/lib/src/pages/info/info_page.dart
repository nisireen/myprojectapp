import 'package:myappproject/src/pages/home/home_page.dart';
import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("MY Info")),
      body: Column(
        children: [
          SizedBox(height: 20,),
          CircleAvatar(
            radius: 80,
            backgroundImage: AssetImage("assets/images/28.PNG"),
          ),
          Text(
            "Nisireen",
            style: TextStyle(
              fontSize: 30,
              fontFamily: "Pacifico",
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            "STUDENT",
            style: TextStyle(
              fontSize: 30,
              fontFamily: "SourceSans3",
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(
            width: 300,
            height: 30,
            child: Divider(color: Colors.grey, thickness: 10),
          ),
          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
            color: Colors.blue.shade700,
            child: Row(children: [Icon(Icons.person),Text("Name : Nisireen nijiyigo")
            ]),
          ),

          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
            color: Colors.blue,
            child: Row(children: [Icon(Icons.book),Text("Major : computer science")
            ]),
          ),

          Container(
            padding: EdgeInsets.all(10),
            margin: EdgeInsets.symmetric(vertical: 15,horizontal: 10),
            color: Colors.blue.shade700,
            child: Row(children: [Icon(Icons.email),Text("Email : 664234028@parichat.skru.ac.th")
            ]),
          ),

        ],
      ),
    );
  } //end
} //end class
