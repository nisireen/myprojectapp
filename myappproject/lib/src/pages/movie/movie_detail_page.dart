import 'package:myappproject/src/model/upcoming_movie_model.dart';
import 'package:myappproject/src/pages/configs/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class MovieDetailPage extends StatefulWidget {
  const MovieDetailPage({super.key});

  @override
  State<MovieDetailPage> createState() => _MovieDetailPageState();
}

enum TtsState { playing, stopped, paused, continued }

class _MovieDetailPageState extends State<MovieDetailPage> {
  late FlutterTts flutterTts;
  Result? _movieModel;

  @override
  void initState() {
    _movieModel = Result();
    initTts();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)?.settings.arguments;
    if (args is Result) {
      _movieModel = args;
    }
    return Scaffold(
      appBar: AppBar(title: Text(_movieModel?.title ?? '')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              child: Card(
                margin: EdgeInsets.all(15),
                elevation: 5,
                clipBehavior: Clip.antiAliasWithSaveLayer,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Image.network(
                  'https://image.tmdb.org/t/p/w500' +
                      (_movieModel?.posterPath ?? ''),
                ),
              ),
            ),
            Text('Popularity ' + (_movieModel?.popularity?.toString() ?? '')),
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Container(
                  color: Colors.amberAccent,
                  child: Card(child: Column(children: [
                    Text('\nOverview'),
                    SizedBox(width: 150,child: Divider(height: 50,color: Colors.yellow,thickness: 5,)),
                    Text(_movieModel?.overview ?? ''),
                    ButtonBar(
                      alignment: MainAxisAlignment.start,
                      children: [
                        IconButton(onPressed: (){
                          _speak(_movieModel?.overview??'');
                        }, icon: Icon(Icons.volume_down_alt,color: Colors.blueGrey,)),
                        IconButton(onPressed: (){
                          _stop();

                        }, icon: Icon(Icons.volume_off,color: Colors.blueGrey,)),
                        IconButton(onPressed: (){
                          _pause();
                        }, icon: Icon(Icons.pause,color: Colors.blueGrey,)),
                        IconButton(onPressed: (){}, icon: Icon(Icons.share,color: Colors.blueGrey,)),
                      ],
                    )
                  ],
                  ),
        
                  )
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
          child: Icon(color: Colors.black,Icons.video_call),
          backgroundColor: Colors.blueGrey,
          onPressed: (){
            Navigator.pushNamed(context, AppRoute.videoPage,arguments: _movieModel?.id);
          }),
    );
  }//end build

  double volume = 0.8;
  double pitch = 1.0;
  double rate = 0.5;
  String? _newVoiceText;

  TtsState ttsState = TtsState.stopped;

  bool get isPlaying => ttsState == TtsState.playing;
  bool get isStopped => ttsState == TtsState.stopped;
  bool get isPaused => ttsState == TtsState.paused;
  bool get isContinued => ttsState == TtsState.continued;

  void initTts() {
    flutterTts = FlutterTts();

    _setAwaitOptions();

    flutterTts.setStartHandler(() {
      setState(() {
        print('Playing');
        ttsState = TtsState.playing;
      });
    });

    flutterTts.setCompletionHandler(() {
      setState(() {
        print('Stop');
        ttsState = TtsState.stopped;
      });
    });

    flutterTts.setCancelHandler(() {
      setState(() {
        print('Cancel');
        ttsState = TtsState.stopped;
      });
    });

    flutterTts.setPauseHandler(() {
      setState(() {
        print('Paused');
        ttsState = TtsState.paused;
      });
    });

    flutterTts.setContinueHandler(() {
      setState(() {
        print('Continued');
        ttsState = TtsState.continued;
      });
    });

    flutterTts.setErrorHandler((msg) {
      setState(() {
        print('Error');
        ttsState = TtsState.stopped;
      });
    });
  }

  Future<void> _speak(String text) async {
    _newVoiceText = text;
    await flutterTts.setVolume(volume);
    await flutterTts.setSpeechRate(rate);
    await flutterTts.setPitch(pitch);

    if (_newVoiceText != null) {
      if (_newVoiceText!.isNotEmpty) {
        await flutterTts.speak(_newVoiceText!);
      }
    }
  }

  Future<void> _setAwaitOptions() async {
    await flutterTts.awaitSpeakCompletion(true);
  }

  Future<void> _stop() async {
    var result = await flutterTts.stop();
    if (result == 1) setState(() => ttsState = TtsState.stopped);
  }

  Future<void> _pause() async {
    var result = await flutterTts.pause();
    if (result == 1) setState(() => ttsState = TtsState.paused);
  }

  @override
  void dispose() {
    super.dispose();
    flutterTts.stop();
  }

}//end class
