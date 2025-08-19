import 'package:shop_shoe/model/song.dart';

const String email = 'abc';
const String password = '123';

Map<String, SongInfo> mapSong = {
  '1': SongInfo(
      artistName: 'Jack - J97',
      audioPath: "assets/audio/thienlyoi.mp3",
      imagePath: 'images/tlo.jpg',
      songTitle: 'Thiên Lý Ơi'),
  '2': SongInfo(
    artistName: 'Sơn Tùng-MTP',
    audioPath: "assets/audio/amthambenem.mp3",
    imagePath: 'images/atbe.jpg',
    songTitle: 'Âm Thầm Bên Em',
  ),
  '3': SongInfo(
    artistName: '',
    audioPath: "assets/audio/hoanobenduong.mp3",
    imagePath: 'images/hoanobenduong1.jpg',
    songTitle: 'Hoa Nở Bên Đường',
  ),
  '4': SongInfo(
    artistName: 'RayO, Huỳnh Văn',
    audioPath: "assets/audio/camtucau.mp3",
    imagePath: 'images/ctc.jpg',
    songTitle: 'Cẩm Tú Cầu',
  ),
  '5': SongInfo(
    artistName: 'Đoàn Lâm, CT',
    audioPath: "assets/audio/hoadiphucseden.mp3",
    imagePath: 'images/hdpd.jpg',
    songTitle: 'Họa Đến Phúc Sẽ Đi',
  ),
  '6': SongInfo(
    artistName: 'Vũ Cát Tường',
    audioPath: "assets/audio/yeuxa.mp3",
    imagePath: 'images/yeuxa1.jpg',
    songTitle: 'Yêu Xa',
  ),
  '7': SongInfo(
    artistName: 'Min, Mr.A',
    audioPath: "assets/audio/coemcho.mp3",
    imagePath: 'images/coemcho.jpg',
    songTitle: 'Có Em Chờ',
  ),
  '8': SongInfo(
    audioPath: "assets/audio/y1nsbdt.mp3",
    imagePath: 'images/y1nsbdt1.jpg',
    songTitle: 'Yêu Một Người...',
    artistName: 'Noo Phước Thịnh',
  ),
  '9': SongInfo(
      artistName: 'Sơn Tùng-MTP',
      audioPath: "assets/audio/dunglamtraitimanhdau.mp3",
      imagePath: 'images/sontung2.jpg',
      songTitle: 'Đừng Làm Trái Tim...'),
  '10': SongInfo(
      artistName: 'Buitruonglinh「Cukak Remix」',
      audioPath: "assets/audio/dtcev_remix_tiktok.mp3",
      imagePath: 'images/dtcev_tiktok.jpg',
      songTitle: 'Đường Tôi Chở Em Về '),
  '11': SongInfo(
      artistName: 'Thazh x Đông Remix',
      audioPath: "assets/audio/natkd_remix.mp3",
      imagePath: 'images/meobeo.jpg',
      songTitle: 'Nếu Ánh Trăng...'),
  '12': SongInfo(
      artistName: 'Rhyder',
      audioPath: "assets/audio/deanhmotminh.mp3",
      imagePath: 'images/da1m.jpg',
      songTitle: 'Để Anh Một Mình'),
  '13': SongInfo(
      artistName: 'DMT, Nguyễn Băng Qua, Trần...',
      audioPath: "assets/audio/oquy.mp3",
      imagePath: 'images/oquy.jpg',
      songTitle: 'Ổ Quỷ'),
  '14': SongInfo(
      artistName: 'BlackPink',
      audioPath: "assets/audio/howyoulikethat.mp3",
      imagePath: 'images/howyoulikethat.jpg',
      songTitle: 'How You Like That'),
  '15': SongInfo(
      artistName: 'BlackPink',
      audioPath: "assets/audio/killthislove.mp3",
      imagePath: 'images/KillThisLove.jpeg',
      songTitle: 'Kill This Love'),
  '16': SongInfo(
      artistName: 'KIỀU CHI COVER',
      audioPath: "assets/audio/atnn.mp3",
      imagePath: 'images/anhthoinhannhuong1.png',
      songTitle: 'Anh Thôi Nhân Nhượng'),
  '17': SongInfo(
      artistName: 'Phan Duy Anh',
      audioPath: "assets/audio/spk.mp3",
      imagePath: 'images/saophaikhoc.jpg',
      songTitle: 'Sao Phải Khóc'),
  '18': SongInfo(
      artistName: 'Double2T',
      audioPath: "assets/audio/spk.mp3",
      imagePath: 'images/damme.jpg',
      songTitle: 'Đam Mê'),
};

int? _currentSongIndex;

Map<String, SongInfo> get playlist => mapSong;
int? get currentSongIndex => _currentSongIndex;

Map<String, SongInfo> mapSongSonTung = {
  '1': SongInfo(
    artistName: 'Sơn Tùng-MTP',
    audioPath: "assets/audio/amthambenem.mp3",
    imagePath: 'images/atbe.jpg',
    songTitle: 'Âm Thầm Bên Em',
  ),
  '2': SongInfo(
      artistName: 'Sơn Tùng-MTP',
      audioPath: "assets/audio/dunglamtraitimanhdau.mp3",
      imagePath: 'images/sontung2.jpg',
      songTitle: 'Đừng Làm Trái Tim...'),
};

Map<String, SongInfo> mapRemixTiktok = {
  '1': SongInfo(
      artistName: 'Buitruonglinh「Cukak Remix」',
      audioPath: "assets/audio/dtcev_remix_tiktok.mp3",
      imagePath: 'images/dtcev_tiktok.jpg',
      songTitle: 'Đường Tôi Chở Em Về '),
  '2': SongInfo(
      artistName: 'Thazh x Đông Remix',
      audioPath: "assets/audio/natkd_remix.mp3",
      imagePath: 'images/meobeo.jpg',
      songTitle: 'Nếu Ánh Trăng kh...'),
};
Map<String, SongInfo> mapRapViet = {
  '1': SongInfo(
      artistName: 'Rhyder',
      audioPath: "assets/audio/deanhmotminh.mp3",
      imagePath: 'images/da1m.jpg',
      songTitle: 'Để Anh Một Mình'),
  '2': SongInfo(
      artistName: 'DMT, Nguyễn Băng Qua, Trần...',
      audioPath: "assets/audio/oquy.mp3",
      imagePath: 'images/oquy.jpg',
      songTitle: 'Ổ Quỷ'),
};

Map<String, SongInfo> mapBlackPink = {
  '1': SongInfo(
      artistName: 'BlackPink',
      audioPath: "assets/audio/howyoulikethat.mp3",
      imagePath: 'images/howyoulikethat.jpg',
      songTitle: 'How You Like That'),
  '2': SongInfo(
      artistName: 'BlackPink',
      audioPath: "assets/audio/killthislove.mp3",
      imagePath: 'images/KillThisLove.jpeg',
      songTitle: 'Kill This Love'),
};
