import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class ThienLyOi extends StatelessWidget {
  const ThienLyOi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: "assets/audio/thienlyoi.mp3",
      imagePath: 'images/tlo.jpg',
      songTitle: 'Thiên Lý Ơi',
      artistName: 'Jack - J97',
    );
  }
}
