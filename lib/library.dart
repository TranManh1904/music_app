import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:shop_shoe/HomePage/HomePage.dart';
import 'package:shop_shoe/HomePage/playmusic/musicplayer.dart';
import 'package:shop_shoe/const.dart';
import 'package:shop_shoe/model/song.dart';
import 'package:shop_shoe/radio/radio.dart';
import 'package:shop_shoe/person.dart';

class Library extends StatefulWidget {
  const Library({super.key});

  @override
  State<Library> createState() => _LibraryState();
}

class _LibraryState extends State<Library> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          iconTheme: const IconThemeData(color: Colors.white, size: 35),
          backgroundColor: Colors.grey.shade900,
          title: const Text(
            'Lybrary',
            style: TextStyle(
                fontSize: 35, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          leading: const Icon(
            Icons.grid_view_rounded,
            color: Colors.white,
          ),
          actions: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(
                    Icons.mic,
                    size: 35,
                    color: Colors.white,
                  ),
                  onPressed: () {},
                ),
                const SizedBox(
                  width: 5,
                ),
                IconButton(
                  icon: const Icon(
                    Icons.search,
                    size: 35,
                    color: Colors.white,
                  ),
                  onPressed: () {},
                ),
              ],
            ),
          ],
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
            // currentIndex: _selectedIndex,
            // onTap: _onItemTapped,
            items: [
              BottomNavigationBarItem(
                icon: IconButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const Library()),
                      );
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
                        MaterialPageRoute(builder: (context) => const Person()),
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
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                Colors.grey.shade900,
                Colors.grey.shade700,
              ])),
          child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: ListView.builder(
                  itemCount: songs.length,
                  itemBuilder: (BuildContext context, int index) {
                    String songKey = (index + 1).toString();
                    return GestureDetector(
                      onTap: () {
                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (context) => MusicPlayer(
                        //       songTitle: mapSong[songKey]!.songTitle,
                        //       artistName: mapSong[songKey]!.artistName,
                        //       audioPath: mapSong[songKey]!.audioPath,
                        //       imagePath: mapSong[songKey]!.imagePath,
                        //     ),
                        //   ),
                        // );
                      },
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 16.0),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8.0),
                          child: AspectRatio(
                            aspectRatio: 1,
                            child: Image.asset(
                              songs[index]['images']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        title: Text(
                          songs[index]['title']!,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: Text(
                          songs[index]['artist']!,
                          style: const TextStyle(color: Colors.white70),
                        ),
                        trailing: IconButton(
                          icon: Icon(Icons.more_vert, color: Colors.white),
                          onPressed: () {
                            // Action for more options
                          },
                        ),
                        onTap: () {
                          // Action for selecting the song
                          // showDialog(
                          //     context: context,
                          //     builder: (ctx) => AlertDialog(
                          //           title: Text(songs[index]['title']!),
                          //           content: Text(
                          //               'Selected ${songs[index]['title']} by ${songs[index]['artist']}'),
                          //           actions: [
                          //             TextButton(
                          //               onPressed: () {
                          //                 Navigator.of(ctx).pop();
                          //               },
                          //               child: Text('OK'),
                          //             ),
                          //           ],
                          //         ));

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => MusicPlayer(
                                songTitle: mapSong[songKey]!.songTitle,
                                artistName: mapSong[songKey]!.artistName,
                                audioPath: mapSong[songKey]!.audioPath,
                                imagePath: mapSong[songKey]!.imagePath,
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  })),
        ));
  }
}
