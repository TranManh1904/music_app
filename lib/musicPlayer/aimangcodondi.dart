import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class AiMangCoDonDi extends StatelessWidget {
  const AiMangCoDonDi({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/kicm.mp3',
      imagePath: 'images/kicm.jpg',
      songTitle: 'Ai Mang Cô Đơn Đi',
      artistName: 'K-ICM, APJ',
    );
  }
}
