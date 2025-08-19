import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shop_shoe/common.dart';

class MusicPlayer extends StatefulWidget {
  final String audioPath;
  final String imagePath;
  final String songTitle;
  final String artistName;

  const MusicPlayer({
    super.key,
    required this.audioPath,
    required this.imagePath,
    required this.songTitle,
    required this.artistName,
  });

  @override
  _MusicPlayerState createState() => _MusicPlayerState();
}

class _MusicPlayerState extends State<MusicPlayer> {
  double _sliderValue = 0.0;
  bool _isPlaying = false;

  late AudioPlayer _player;
  StreamSubscription? a;
  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    _init();
  }

  Future<void> _init() async {
    try {
      await _player.setAsset(widget.audioPath);
      a = _player.positionStream.listen((position) {
        setState(() {
          if (_player.duration != null) {
            _sliderValue = min(
                position.inMilliseconds / _player.duration!.inMilliseconds,
                1.0);
          }
        });
      });
    } catch (e) {
      print("Error loading audio source: $e");
    }
  }

  @override
  void dispose() {
    a?.cancel();
    _player.dispose();
    super.dispose();
  }

  Stream<PositionData> get _positionDataStream =>
      Rx.combineLatest3<Duration, Duration, Duration?, PositionData>(
          _player.positionStream,
          _player.bufferedPositionStream,
          _player.durationStream,
          (position, bufferedPosition, duration) => PositionData(
              position, bufferedPosition, duration ?? Duration.zero));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white,
          size: 27,
        ),
        backgroundColor: Colors.grey.shade900,
        title: const Text(
          'Playing',
          style: TextStyle(
              fontSize: 27, color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(
                Icons.more_horiz,
                size: 27,
              ))
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
              Colors.grey.shade900,
              Colors.grey.shade700,
            ])),
        child: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipOval(
                    child: Image.asset(
                  widget.imagePath,
                  width: 350,
                  height: 350,
                  fit: BoxFit.cover,
                )),
                const SizedBox(
                  height: 20,
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.share,
                            color: Colors.white,
                            size: 27,
                          )),
                      const SizedBox(
                        width: 20,
                      ),
                      Column(
                        children: <Widget>[
                          Text(
                            widget.songTitle,
                            style: const TextStyle(
                                color: Colors.white, fontSize: 23),
                          ),
                          Text(
                            widget.artistName,
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 16),
                          ),
                        ],
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      IconButton(
                          onPressed: () {},
                          icon: const Icon(
                            Icons.favorite,
                            color: Colors.white,
                            size: 27,
                          )),
                    ],
                  ),
                ),
                Slider(
                  activeColor: Colors.white,
                  value: _sliderValue,
                  onChanged: (newValue) {
                    final position =
                        newValue * _player.duration!.inMilliseconds;
                    _player.seek(Duration(milliseconds: position.toInt()));
                  },
                ),
                StreamBuilder<Duration>(
                  stream: _player.positionStream,
                  builder: (context, snapshot) {
                    final position = snapshot.data ?? Duration.zero;
                    return Text(
                      '${formatDuration(position)} / ${formatDuration(_player.duration ?? Duration.zero)}',
                      style: const TextStyle(fontSize: 18, color: Colors.white),
                    );
                  },
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () {
                        _player.stop();
                      },
                      icon: const Icon(
                        Icons.shuffle,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        _player.pause();
                      },
                      icon: const Icon(
                        Icons.skip_previous,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    StreamBuilder<PlayerState>(
                      stream: _player.playerStateStream,
                      builder: (context, snapshot) {
                        final playerState = snapshot.data;
                        final processingState = playerState?.processingState;
                        final playing = playerState?.playing;
                        if (processingState == ProcessingState.loading ||
                            processingState == ProcessingState.buffering) {
                          return Container(
                            margin: const EdgeInsets.all(8.0),
                            width: 64.0,
                            height: 64.0,
                            child: const CircularProgressIndicator(),
                          );
                        } else if (playing != true) {
                          return IconButton(
                            icon: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                            ),
                            iconSize: 64.0,
                            onPressed: _player.play,
                          );
                        } else if (processingState !=
                            ProcessingState.completed) {
                          return IconButton(
                            icon: const Icon(
                              Icons.pause,
                              color: Colors.white,
                            ),
                            iconSize: 64.0,
                            onPressed: _player.pause,
                          );
                        } else {
                          return IconButton(
                            icon: const Icon(
                              Icons.replay,
                              color: Colors.white,
                            ),
                            iconSize: 64.0,
                            onPressed: () => _player.seek(Duration.zero,
                                index: _player.effectiveIndices!.first),
                          );
                        }
                      },
                    ),
                    IconButton(
                      onPressed: () {
                        _player.seekToPrevious();
                      },
                      icon: const Icon(
                        Icons.skip_next,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        _player.stop();
                      },
                      icon: const Icon(
                        Icons.repeat,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 15, top: 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Những Bài Hát Liên Quan',
                            style: TextStyle(
                                fontSize: 27,
                                fontWeight: FontWeight.bold,
                                color: Colors.white),
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          Icon(
                            Icons.arrow_forward_ios,
                            color: Colors.white,
                          )
                        ],
                      )
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        Navigator.popAndPushNamed(context, '/amthambenem');
                      },
                      child: Container(
                        width: 390,
                        padding: const EdgeInsets.all(20.0),
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          border:
                              Border.all(color: Colors.transparent, width: 2.0),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 80.0,
                                  height: 80.0,
                                  color: Colors.white,
                                  child: Image.asset("images/atbe.jpg"),
                                ),
                              ],
                            ),
                            const SizedBox(width: 10.0),
                            const Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Âm Thầm Bên Em',
                                  style: TextStyle(
                                      fontSize: 21, color: Colors.white),
                                ),
                                Text(
                                  'Sơn Tùng-MTP',
                                  style: TextStyle(
                                      fontSize: 15, color: Colors.white),
                                ),
                              ],
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Container(
                                padding: const EdgeInsets.only(
                                  left: 25,
                                ),
                                child: IconButton(
                                  color: Colors.white,
                                  onPressed: () {},
                                  icon: const Icon(Icons.info_outline_rounded),
                                ))
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
