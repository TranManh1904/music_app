import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class HoaDiPhucSeDen extends StatelessWidget {
  const HoaDiPhucSeDen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/hoadiphucseden.mp3',
      imagePath: 'images/hdpd.jpg',
      songTitle: 'Họa Đi Phúc Sẽ Đến',
      artistName: 'Đoàn Lâm, CT',
    );
  }
}
