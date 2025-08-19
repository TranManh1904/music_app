import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class DamMe extends StatelessWidget {
  const DamMe({super.key});

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/damme.mp3',
      imagePath: 'images/damme.jpg',
      songTitle: 'Đam Mê',
      artistName: 'Double2T',
    );
  }
}
