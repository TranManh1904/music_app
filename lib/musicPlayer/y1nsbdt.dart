import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class Yeu1NguoiSaoBuonDenThe extends StatelessWidget {
  const Yeu1NguoiSaoBuonDenThe({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: "assets/audio/y1nsbdt.mp3",
      imagePath: 'images/y1nsbdt1.jpg',
      songTitle: 'Yêu Một Người...',
      artistName: 'Noo Phước Thịnh',
    );
  }
}
