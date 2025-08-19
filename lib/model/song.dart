class SongInfo {
  String audioPath;
  String imagePath;
  String songTitle;
  String artistName;

  SongInfo(
      {required this.artistName,
      required this.audioPath,
      required this.imagePath,
      required this.songTitle});
}

const songs = [
  {'title': 'Thiên Lý Ơi', 'artist': 'Jack-J97', 'images': 'images/tlo.jpg'},
  {
    'title': 'Âm Thầm Bên Em',
    'artist': 'Sơn Tùng - MTP',
    'images': 'images/atbe.jpg'
  },
  {
    'title': 'Hoa Nở Bên Đường',
    'artist': 'Quang Đăng Trần',
    'images': 'images/hoanobenduong1.jpg'
  },
  {
    'title': 'Cẩm Tú Cầu',
    'artist': 'RayO, Huỳnh Văn',
    'images': 'images/ctc.jpg'
  },
  {
    'title': 'Họa Đến Phúc Sẽ Đi',
    'artist': 'Đoàn Lâm, CT',
    'images': 'images/hdpd.jpg'
  },
  {'title': 'Yêu Xa', 'artist': 'Vũ Cát Tường', 'images': 'images/yeuxa1.jpg'},
  {'title': 'Có Em Chờ', 'artist': 'Min, Mr.A', 'images': 'images/coemcho.jpg'},
  {
    'title': 'Yêu Một Người Sao Buồn Đến Thế',
    'artist': 'Noo Phước Thịnh',
    'images': 'images/y1nsbdt1.jpg'
  },
  {
    'title': 'Đừng Làm Trái Tim Anh Đau',
    'artist': 'Sơn Tùng M-TP',
    'images': 'images/sontung2.jpg'
  },
  {
    'title': 'Đường Tôi Chở Em Về ',
    'artist': ' Buitruonglinh「Cukak Remix」',
    'images': 'images/dtcev_tiktok.jpg'
  },
  {
    'title': 'Nếu Ánh Trăng Kh Đến',
    'artist': 'Thazh x Đông Remix',
    'images': 'images/meobeo.jpg'
  },
  {'title': 'Để Anh Một Mình', 'artist': 'Rhyder', 'images': 'images/da1m.jpg'},
  {
    'title': 'Ổ Quỷ',
    'artist': 'DMT, Nguyễn Băng Qua, Trần Lả Lướt, Rocky CDE',
    'images': 'images/oquy.jpg'
  },
  {
    'title': 'How You Like That',
    'artist': 'BlackPink',
    'images': 'images/howyoulikethat.jpg'
  },
  {
    'title': 'Kill This Love',
    'artist': 'BlackPink',
    'images': 'images/KillThisLove.jpeg'
  },
  {
    'title': 'Anh Thôi Nhân Nhượng',
    'artist': 'Kiều Chi Cover',
    'images': 'images/anhthoinhannhuong1.png'
  },
  {
    'title': 'Sao Phải Khóc',
    'artist': 'Phan Duy Anh',
    'images': 'images/saophaikhoc.jpg'
  },
  {'title': 'Đam Mê', 'artist': 'Double2T', 'images': 'images/damme.jpg'},
];

const songsSonTung = [
  {
    'title': 'Âm Thầm Bên Em',
    'artist': 'Sơn Tùng M-TP',
    'images': 'images/atbe.jpg'
  },
  {
    'title': 'Đừng Làm Trái Tim Anh Đau',
    'artist': 'Sơn Tùng M-TP',
    'images': 'images/sontung2.jpg'
  },
];

const songRemixTiktok = [
  {
    'title': 'Đường Tôi Chở Em Về ',
    'artist': ' Buitruonglinh「Cukak Remix」',
    'images': 'images/dtcev_tiktok.jpg'
  },
  {
    'title': 'Nếu Ánh Trăng Không Đến',
    'artist': 'Thazh x Đông Remix',
    'images': 'images/meobeo.jpg'
  },
];

const songRapViet = [
  {'title': 'Để Anh Một Mình', 'artist': 'Rhyder', 'images': 'images/da1m.jpg'},
  {
    'title': 'Ổ Quỷ',
    'artist': 'DMT, Nguyễn Băng Qua, Trần Lả Lướt, Rocky CDE',
    'images': 'images/oquy.jpg'
  },
];

const songBlackPink = [
  {
    'title': 'How You Like That',
    'artist': 'BlackPink',
    'images': 'images/howyoulikethat.jpg'
  },
  {
    'title': 'Kill This Love',
    'artist': 'BlackPink',
    'images': 'images/KillThisLove.jpeg'
  },
];
