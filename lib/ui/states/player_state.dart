import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../model/songs/song.dart';

class PlayerState extends ChangeNotifier {
  Song? _currentSong;
  bool _isStop = false;

  Song? get currentSong => _currentSong;
  bool get isStop => _isStop;
  
  IconData get icon {
    if (isStop) {
      return Icons.play_arrow;
    } else {
      return Icons.stop;
    }
  }

  void start(Song song) {
    _isStop = false;
    _currentSong = song;

    notifyListeners();
  }

  void stop() {
    _isStop = !_isStop;

    notifyListeners();
  }
}
