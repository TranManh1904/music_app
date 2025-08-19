import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class SaoPhaiKhoc extends StatelessWidget {
  const SaoPhaiKhoc({super.key});

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/spk.mp3',
      imagePath: 'images/saophaikhoc.jpg',
      songTitle: 'Sao Phải Khóc',
      artistName: 'Phan Duy Anh',
    );
  }
}
