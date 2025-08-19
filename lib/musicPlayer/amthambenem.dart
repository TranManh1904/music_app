import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class AmThamBenEm extends StatelessWidget {
  const AmThamBenEm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/amthambenem.mp3',
      imagePath: 'images/atbe.jpg',
      songTitle: 'Âm Thầm Bên Em',
      artistName: 'Sơn Tùng M-TP',
    );
  }
}
