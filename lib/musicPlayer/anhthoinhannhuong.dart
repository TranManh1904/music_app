import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class AnhThoiNhanNhuong extends StatelessWidget {
  const AnhThoiNhanNhuong({super.key});

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/atnn.mp3',
      imagePath: 'images/anhthoinhannhuong1.png',
      songTitle: 'Anh Thôi Nhân Nhượng',
      artistName: 'Kiều Chi Cover',
    );
  }
}
