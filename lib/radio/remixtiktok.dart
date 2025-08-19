import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:shop_shoe/HomePage/HomePage.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';
import 'package:shop_shoe/const.dart';
import 'package:shop_shoe/model/song.dart';
import 'package:shop_shoe/person.dart';
import 'package:shop_shoe/radio/radio.dart';

class RemixTiktok extends StatefulWidget {
  const RemixTiktok({super.key});

  @override
  State<RemixTiktok> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<RemixTiktok> {
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
              Colors.grey.shade900,
              Colors.grey.shade700,
            ])),
        child: Scaffold(
            backgroundColor: Colors.transparent,
            appBar: PreferredSize(
              preferredSize: const Size.fromHeight(100.0),
              child: AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                flexibleSpace: Column(
                  children: <Widget>[
                    Container(
                      padding:
                          const EdgeInsets.only(top: 20, left: 50, right: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: TextFormField(
                              decoration: const InputDecoration(
                                border: InputBorder.none,
                                hintText: 'Bạn muốn nghe gì...',
                                hintStyle: TextStyle(color: Colors.white70),
                                icon: Icon(Icons.search, color: Colors.white),
                              ),
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                automaticallyImplyLeading: true,
                iconTheme: const IconThemeData(
                  color: Colors.white,
                ),
              ),
            ),
            bottomNavigationBar: Container(
              decoration: BoxDecoration(boxShadow: [
                BoxShadow(
                    blurRadius: 5, color: Colors.grey.shade900, spreadRadius: 5)
              ]),
              child: BottomNavigationBar(
                unselectedItemColor: Colors.white,
                iconSize: 35,
                selectedFontSize: 15,
                backgroundColor: Colors.grey.shade900,
                type: BottomNavigationBarType.fixed,
                selectedItemColor: Colors.white,
                items: [
                  BottomNavigationBarItem(
                    icon: IconButton(
                        onPressed: () {
                          Navigator.pushReplacementNamed(context, '/thuvien');
                        },
                        icon: const Icon(
                          Icons.library_books,
                        )),
                    label: 'thư viện',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const HomeGreen()),
                          );
                        },
                        icon: const Icon(
                          FeatherIcons.radio,
                        )),
                    label: 'Khám phá',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const MusicChart()),
                          );
                        },
                        icon: const Icon(
                          Icons.radio_button_checked,
                        )),
                    label: 'Radio',
                  ),
                  BottomNavigationBarItem(
                    icon: IconButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const Person()),
                          );
                        },
                        icon: const Icon(
                          FeatherIcons.user,
                        )),
                    label: 'Cá Nhân',
                  )
                ],
              ),
            ),
            body: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            height: 230,
                            width: 230,
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                image: const DecorationImage(
                                    image:
                                        AssetImage('images/remixtiktok.jpg'))),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Tik Tok Remix Việt',
                                style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              const Text(
                                'Heathens (Tiktok Việt Nam 2024)',
                                style: TextStyle(
                                    fontSize: 19, color: Colors.white),
                              ),
                              const SizedBox(
                                height: 15,
                              ),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.favorite,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  const Icon(
                                    Icons.comment_rounded,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                  const SizedBox(
                                    width: 15,
                                  ),
                                  const Icon(
                                    Icons.screen_share_outlined,
                                    size: 30,
                                    color: Colors.white,
                                  ),
                                  Expanded(
                                      child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      IconButton(
                                          onPressed: () {},
                                          icon: const Icon(
                                            Icons.shuffle,
                                            size: 30,
                                            color: Colors.white,
                                          )),
                                      Container(
                                        padding: const EdgeInsets.all(8),
                                        height: 50,
                                        width: 150,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20),
                                            gradient:
                                                const LinearGradient(colors: [
                                              Color.fromARGB(255, 96, 48, 207),
                                              Color.fromARGB(255, 24, 172, 218),
                                            ])),
                                        child: InkWell(
                                          splashColor: Colors.transparent,
                                          highlightColor: Colors.transparent,
                                          onTap: () {},
                                          child: const Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Icon(
                                                Icons.play_arrow_rounded,
                                                size: 30,
                                                color: Colors.white,
                                              ),
                                              Text(
                                                'Phát tất cả',
                                                style: TextStyle(
                                                    fontSize: 20,
                                                    color: Colors.white,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              )
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ))
                                ],
                              )
                            ],
                          ),
                          Column(children: [
                            ListView.builder(
                              shrinkWrap: true,
                              itemCount: songsSonTung.length,
                              itemBuilder: (BuildContext context, int index) {
                                String songKey = (index + 1).toString();
                                return GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => MusicPlayer(
                                          songTitle: mapRemixTiktok[songKey]!
                                              .songTitle,
                                          artistName: mapRemixTiktok[songKey]!
                                              .artistName,
                                          audioPath: mapRemixTiktok[songKey]!
                                              .audioPath,
                                          imagePath: mapRemixTiktok[songKey]!
                                              .imagePath,
                                        ),
                                      ),
                                    );
                                  },
                                  child: ListTile(
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 8, horizontal: 16),
                                    leading: ClipRRect(
                                      borderRadius: BorderRadius.circular(10),
                                      child: Image.asset(
                                        songRemixTiktok[index]['images']!,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    title: Text(
                                      songRemixTiktok[index]['title']!,
                                      style:
                                          const TextStyle(color: Colors.white),
                                    ),
                                    subtitle: Text(
                                      songRemixTiktok[index]['artist']!,
                                      style: const TextStyle(
                                          color: Colors.white70),
                                    ),
                                    trailing: IconButton(
                                      icon: Icon(Icons.more_vert,
                                          color: Colors.white),
                                      onPressed: () {},
                                    ),
                                  ),
                                );
                              },
                            ),
                          ])
                        ])))));
  }
}
