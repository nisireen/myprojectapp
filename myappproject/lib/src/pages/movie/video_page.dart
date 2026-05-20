import 'package:myappproject/src/model/video_model.dart';
import 'package:myappproject/src/services/network.dart';
import 'package:flutter/material.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  Future<VideoModel>? _vdoModel;
  String? _id;

  @override
  Widget build(BuildContext context) {
    Object? args = ModalRoute.of(context)?.settings.arguments;
    _id = args.toString();
    _vdoModel = NetworkService().getVideoDio(_id ?? '');

    return Scaffold(
        appBar: AppBar(title: Text("Video Page")),
        body: Container(child: FutureBuilder(future: _vdoModel, builder: (context, snapshot) {
          if(snapshot.hasData){
            return ListView.builder(
              itemCount: snapshot.data?.results?.length,
              itemBuilder: (context, index) {
                var vdo = snapshot.data?.results?[index];
                YoutubePlayerController _controller = YoutubePlayerController(
                  initialVideoId: vdo?.key??'',
                  flags: YoutubePlayerFlags(
                    autoPlay: true,
                    mute: false,
                  ),
                );
                return Card(child: Column(children: [
                  Text(vdo?.name ?? ''),
                  YoutubePlayer(
                    controller: _controller,
                    liveUIColor: Colors.amber,
                  ),
                ],),);
            },);
          }else{
            return Center(child: CircularProgressIndicator());
          }
        } ),
        ),
    );
  } //end build
} //end class