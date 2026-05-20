import 'package:flutter/material.dart';
import 'package:myappproject/src/model/game_model.dart';
import 'package:myappproject/src/pages/configs/api.dart';
import 'package:myappproject/src/pages/configs/app_route.dart';

import 'package:myappproject/src/services/network.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  Future<GameModel>? _GameModel;

  @override
  void initState() {
    _GameModel = NetworkService().getAllGameDio();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('game')),
      body: Container(
        child: FutureBuilder(
          future: _GameModel,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.6,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                ),
                itemCount: snapshot.data?.games?.length,
                itemBuilder: (context, index) {
                  var game = snapshot.data?.games?[index];
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ListTile(
                      onTap: () {
                        //Navigator.pushNamed(context, AppRoute.movieDetail ,arguments: movie);
                      },
                      tileColor: index.isEven
                          ? Colors.blueGrey.shade300
                          : Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.all(
                          Radius.circular(10),
                        ),
                      ),
                      title: Column(
                        children: [
                          SizedBox(
                            width: 100,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: game?.gameImg != ""
                                  ? Image.network(Api.GAME_API_IMAGE + (game?.gameImg ?? ''),height: 150)
                                  : Image.asset('assets/images/no_photo.png',height: 150,)
                            ),
                          ),
                          Flexible(
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    (game?.gameId ?? '') +
                                        '' +
                                        (game?.gameName ?? ''),
                                  ),
                                  game?.gameStock == '0'
                                      ? Text(
                                          '฿' +
                                              (game?.gamePrice?.toString() ?? '') + 'out of stock',
                                        )
                                      : Text(
                                          '฿' +
                                              (game?.gamePrice?.toString() ?? '') +
                                              '  ' +
                                              (game?.gameStock?.toString() ?? '') +
                                              'items',
                                        ),
                                  Row(children: [
                                    IconButton(onPressed: (){
                                      Navigator.pushNamed(context, AppRoute.gameManage,arguments: game);
                                    }, icon: Icon(Icons.edit)),
                                    IconButton(onPressed: (){
                                      _showMyDialog(game?.id.toString()??'');
                                    }, icon: Icon(Icons.delete_forever))
                                  ],)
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
      floatingActionButton: FloatingActionButton(child: Icon(Icons.add),onPressed: (){
        Navigator.pushNamed(context, AppRoute.gameManage);
      }),
    );
  }//end build

  Future<void> _showMyDialog(String id) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // user must tap button!
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Confirmation'),
          content: const SingleChildScrollView(
            child: ListBody(
              children: <Widget>[
                Text('Would you like to delete of this game?'),
                SizedBox(height: 20,),
                Icon(Icons.delete_forever , size: 40,color: Colors.redAccent,),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              child: const Text('Cancel'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: const Text('OK'),
              onPressed: () async {
                Navigator.of(context).pop();
                try{
                  final message = await NetworkService().deleteGameDio(id);
                  print(message);
                  if(message=='Delete Successfully'){
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Delete Compete')));
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Delete Fail')));
                  }
                  setState(() {

                  });
                  initState();
                }catch(ex){
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Delete Fail')));
                }
              },
            ),
          ],
        );
      },
    );
  }
} //end Game