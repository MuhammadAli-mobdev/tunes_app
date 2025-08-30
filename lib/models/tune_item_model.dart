import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

class TuneItemModel {
  final String soundPath;
  final Color color;

  const TuneItemModel({required this.soundPath, required this.color});

  void playSound() async {
    final player = AudioPlayer();
    await player.play(AssetSource(soundPath));
  }
}
