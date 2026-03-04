import 'package:week6/model/songs/song.dart';

abstract class HistoryRepository{
  List<Song> fetchHistorySongs();
  List<Song> fetchRecentSongs();
  void addNewRecentSongs(Song song);
  
}
