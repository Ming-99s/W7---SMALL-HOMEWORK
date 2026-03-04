import 'package:flutter/material.dart';
import 'package:week6/model/songs/song.dart';

class SongTile extends StatelessWidget {
  const SongTile({
    super.key,
    required this.song,
    required this.isPlaying,
    required this.isStop,
    required this.onTap,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;
  final bool isStop;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isPlaying ? "Playing" : "",
            style: TextStyle(color: Colors.amber),
          ),
          isStop ? SizedBox(width: 10,) : SizedBox.shrink(),
          isPlaying ? 
          isStop ? Container(
            padding: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
            decoration: BoxDecoration(
              border: Border.all(),

            ),
            child: Text('Stop'),
          ) : SizedBox.shrink()
          : SizedBox.shrink(),
        ],
      ),
    );
  }
}
