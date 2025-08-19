import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class CamTuCau extends StatelessWidget {
  const CamTuCau({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/camtucau.mp3',
      imagePath: 'images/ctc.jpg',
      songTitle: 'Cẩm Tú Cầu',
      artistName: 'RayO, Huỳnh Văn',
    );
  }
}
