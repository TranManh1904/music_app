import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:shop_shoe/HomePage/HomePage.dart';
import 'package:shop_shoe/library.dart';
import 'package:shop_shoe/musicPlayer/CoEmCho.dart';
import 'package:shop_shoe/musicPlayer/aimangcodondi.dart';
import 'package:shop_shoe/musicPlayer/anhthoinhannhuong.dart';
import 'package:shop_shoe/musicPlayer/camtucau.dart';
import 'package:shop_shoe/musicPlayer/chacaikhongbangem.dart';
import 'package:shop_shoe/musicPlayer/damme.dart';
import 'package:shop_shoe/musicPlayer/hoadiphucseden.dart';
import 'package:shop_shoe/musicPlayer/hoanobenduong.dart';
import 'package:shop_shoe/musicPlayer/saophaikhoc.dart';
import 'package:shop_shoe/musicPlayer/y1nsbdt.dart';
import 'package:shop_shoe/loginPage/loginPage.dart';
import 'package:shop_shoe/musicPlayer/amthambenem.dart';
import 'package:shop_shoe/musicPlayer/thienlyoi.dart';
import 'package:shop_shoe/musicPlayer/yeuxa.dart';
import 'package:shop_shoe/radio/blackpink.dart';
import 'package:shop_shoe/radio/ch%E1%BB%A7%20%C4%91%E1%BB%81/nhactre.dart';
import 'package:shop_shoe/radio/ch%E1%BB%A7%20%C4%91%E1%BB%81/tiktok.dart';
import 'package:shop_shoe/radio/radio.dart';
import 'package:shop_shoe/person.dart';
import 'package:shop_shoe/radio/rapviet.dart';
import 'package:shop_shoe/radio/remixtiktok.dart';
import 'package:shop_shoe/radio/topsongsontung.dart';

void main() {
  debugPaintSizeEnabled = false;
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const HomeGreen(),
        '/yeu1nguoisaobuondenthe': (context) => const Yeu1NguoiSaoBuonDenThe(),
        '/amthambenem': (context) => const AmThamBenEm(),
        '/thienlyoi': (context) => const ThienLyOi(),
        '/camtucau': (context) => const CamTuCau(),
        '/hoanobenduong': (context) => const HoaNoBenDuong(),
        '/yeuxa': (context) => const YeuXa(),
        '/coemcho': (context) => const CoEmCho(),
        '/kicm': (context) => const AiMangCoDonDi(),
        '/hoadiphucseden': (context) => const HoaDiPhucSeDen(),
        '/anhthoinhannhuong': (context) => const AnhThoiNhanNhuong(),
        '/saophaikhoc': (context) => const SaoPhaiKhoc(),
        '/damme': (context) => const DamMe(),
        '/chacaikhongbangem': (context) => const ChacAiKhongBangEm(),
        '/thuvien': (context) => const Library(),
        '/radio': (context) => const MusicChart(),
        '/topsontung': (context) => const TopSongSonTung(),
        '/remixtiktok': (context) => const RemixTiktok(),
        '/rapviet': (context) => const RapViet(),
        '/blackpink': (context) => const BlackPink(),
        '/nhactre': (context) => const NhacTre(),
        '/tiktok': (context) => const TikTok(),
        '/person': (context) => const Person(),
      },
    );
  }
}
