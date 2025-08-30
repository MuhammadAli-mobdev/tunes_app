import 'package:flutter/material.dart';
import 'package:tunes_app/components/tune_item_container.dart';
import 'package:tunes_app/models/tune_item_model.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<TuneItemModel> tunes = const [
    TuneItemModel(soundPath: 'sounds/note1.wav', color: Color(0xfffe3f39)),
    TuneItemModel(soundPath: 'sounds/note2.wav', color: Color(0xfffd972b)),
    TuneItemModel(soundPath: 'sounds/note3.wav', color: Color(0xfffdeb56)),
    TuneItemModel(soundPath: 'sounds/note4.wav', color: Color(0xff33af57)),
    TuneItemModel(soundPath: 'sounds/note5.wav', color: Color(0xff009587)),
    TuneItemModel(soundPath: 'sounds/note6.wav', color: Color(0xff007bc0)),
    TuneItemModel(soundPath: 'sounds/note7.wav', color: Color(0xff4c1251)),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Color(0xff243138),
        title: Text('Flutter Tune', style: TextStyle(color: Colors.white)),
      ),
      body: Column(
        children: tunes.map((item) => TuneItemContainer(item: item)).toList(),
      ),
    );
  }

  // List<Widget> getList() {
  //   List<Widget> tuneContainers = [];
  //   for (var i = 0; i < tunes.length; i++) {
  //     tuneContainers.add(Expanded(child: TuneItemContainer(item: tunes[i])));
  //   }
  //   return tuneContainers;
  // }
}
