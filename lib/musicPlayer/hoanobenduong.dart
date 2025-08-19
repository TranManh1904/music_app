import 'package:flutter/material.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';

class HoaNoBenDuong extends StatelessWidget {
  const HoaNoBenDuong({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MusicPlayer(
      audioPath: 'assets/audio/hoanobenduong.mp3',
      imagePath: 'images/hoanobenduong1.jpg',
      songTitle: 'Hoa Nở Bên Đường',
      artistName: 'Quang Đăng Trần',
    );
  }
}
