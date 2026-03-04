import 'package:week6/data/repositories/history/history_repository.dart';
import 'package:week6/model/songs/song.dart';

class UserHistoryRepository implements HistoryRepository {
  final List<Song> recentSongs = [];
  final List<Song> historySongs = [];

  @override
  List<Song> fetchHistorySongs() {
    return List.unmodifiable(
      historySongs.where((r) => !recentSongs.contains(r)).toList(),
    );
  }

  @override
  void addNewRecentSongs(Song song) {
    if (!historySongs.contains(song)) {
      historySongs.add(song);
    }

    recentSongs.remove(song);
    recentSongs.insert(0, song);
    if (recentSongs.length > 2) {
      recentSongs.removeLast();
    }

  }

  @override
  List<Song> fetchRecentSongs() {
    return List.unmodifiable(recentSongs);
  }
}
