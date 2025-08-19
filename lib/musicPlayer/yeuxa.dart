import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class YeuXa extends StatelessWidget {
  const YeuXa({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/yeuxa.mp3',
      imagePath: 'images/yeuxa1.jpg',
      songTitle: 'Yêu Xa',
      artistName: 'Vũ Cát Tường',
    );
  }
}
