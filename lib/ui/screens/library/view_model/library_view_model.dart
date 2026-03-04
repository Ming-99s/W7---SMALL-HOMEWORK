import 'package:flutter/material.dart';
import 'package:week6/data/repositories/history/history_repository.dart';
import 'package:week6/data/repositories/songs/song_repository.dart';
import 'package:week6/model/songs/song.dart';
import 'package:week6/ui/states/player_state.dart';
import 'package:week6/ui/states/settings_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository _songRepository;
  final AppSettingsState _settingsState;
  final PlayerState _playerState;
  final HistoryRepository _historyRepository;

  List<Song> _songs = [];

  LibraryViewModel({
    required HistoryRepository historyRepository,
    required SongRepository songRepository,
    required AppSettingsState settingsState,
    required PlayerState playerState,
  }) : _songRepository = songRepository,
       _playerState = playerState,
       _settingsState = settingsState,
       _historyRepository = historyRepository;

  void init() {
    _songs = _songRepository.fetchSongs();
    _playerState.addListener(_onChange);
  }

  void _onChange() {
    notifyListeners();
  }

  @override
  void dispose() {
    _playerState.removeListener(_onChange);
    super.dispose();
  }

  Color get colorTheme => _settingsState.theme.backgroundColor;

  List<Song> get songs => _songs;

  Song? get currentSong => _playerState.currentSong;

  bool get isStop => _playerState.isStop;

  IconData get iconPlayState => _playerState.icon;

  void start(Song song) {
    _playerState.start(song);
    _historyRepository.addNewRecentSongs(song);

    notifyListeners();
  }

  void stop() {
    _playerState.stop();
  }
}
