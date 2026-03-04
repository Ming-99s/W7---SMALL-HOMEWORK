import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:week6/ui/core/widget/song_tile.dart';
import 'package:week6/ui/screens/home/view_model/home_view_model.dart';
import 'package:week6/ui/theme/theme.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeViewModel vm = context.watch<HomeViewModel>();
    return 
      Container(
        color: vm.colorTheme,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Recent Songs',style: AppTextStyles.heading,),
            Expanded(
            child: ListView.builder(
              itemCount: vm.recentSongs.length,
              itemBuilder: (context, index) => SongTile(
                song: vm.recentSongs[index],
                isPlaying: vm.currentSong == vm.recentSongs[index],
                onTap: () {
                  vm.start(vm.recentSongs[index]);
                },
                isStop: vm.isStop,
              ),
            ),
          ),
        
           Text('Songs you might like',style: AppTextStyles.heading,),
           
        
          Expanded(
            child: ListView.builder(
              itemCount: vm.historySongs.length,
              itemBuilder: (context, index) => SongTile(
                song: vm.historySongs[index],
                isPlaying: vm.currentSong == vm.historySongs[index],
                onTap: () {
                  vm.start(vm.historySongs[index]);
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
