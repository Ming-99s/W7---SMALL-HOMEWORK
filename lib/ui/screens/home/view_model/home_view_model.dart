import 'package:flutter/material.dart';
import 'package:week6/data/repositories/history/history_repository.dart';
import 'package:week6/ui/states/player_state.dart';
import 'package:week6/ui/states/settings_state.dart';
import 'package:week6/model/songs/song.dart';

class HomeViewModel extends ChangeNotifier {
  final HistoryRepository _historyRepository;
  final PlayerState _playerState;
  final AppSettingsState _settingsState;

  List<Song> _recentSongs = [];
  List<Song> _historySongs = [];

  HomeViewModel({
    required HistoryRepository historyRepository,
    required PlayerState playerState,
    required AppSettingsState settingsState,
  }) : _historyRepository = historyRepository,
       _playerState = playerState,
       _settingsState = settingsState;

  void init() {
    // Load initial data
    _recentSongs = _historyRepository.fetchRecentSongs();
    _historySongs = _historyRepository.fetchHistorySongs();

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

  List<Song> get recentSongs => _recentSongs;
  List<Song> get historySongs => _historySongs;
  Song? get currentSong => _playerState.currentSong;
  bool get isStop => _playerState.isStop;
    IconData get iconPlayState => _playerState.icon;
    Color get colorTheme => _settingsState.theme.backgroundColor;


  void start(Song song) {
    _playerState.start(song);

    _historyRepository.addNewRecentSongs(song);

    _recentSongs = _historyRepository.fetchRecentSongs();
    _historySongs = _historyRepository.fetchHistorySongs();

    notifyListeners();
  }

  void stop() {
    _playerState.stop();
    notifyListeners();
  }
}
