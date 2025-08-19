import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class ChacAiKhongBangEm extends StatelessWidget {
  const ChacAiKhongBangEm({super.key});

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/cakbe.mp3',
      imagePath: 'images/ckabe.jpg',
      songTitle: 'Chắc Ai Không...',
      artistName: 'Hương Ly',
    );
  }
}
