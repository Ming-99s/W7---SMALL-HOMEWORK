import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week6/ui/screens/library/view_model/library_view_model.dart';
import 'package:week6/ui/core/widget/song_tile.dart';

import '../../../theme/theme.dart';

class LibraryScreen extends StatelessWidget {
  const LibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LibraryViewModel vm = context.watch<LibraryViewModel>();

    return Container(
      color: vm.colorTheme,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 16),
          Text("Library", style: AppTextStyles.heading),

          SizedBox(height: 50),

          Expanded(
            child: ListView.builder(
              itemCount: vm.songs.length,
              itemBuilder: (context, index) => SongTile(
                song: vm.songs[index],
                isPlaying: vm.currentSong == vm.songs[index],
                onTap: () {
                  vm.start(vm.songs[index]);
                },
                isStop: vm.isStop,
              ),
            ),
          ),
         
        ],
      ),
    );
  }
}
