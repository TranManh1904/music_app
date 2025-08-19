import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class CoEmCho extends StatelessWidget {
  const CoEmCho({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/coemcho.mp3',
      imagePath: 'images/coemcho.jpg',
      songTitle: 'Có Em Chờ',
      artistName: 'Min',
    );
  }
}
