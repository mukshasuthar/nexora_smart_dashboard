import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:nexora_smart_dashboard/core/utils/date_formatter.dart';
import 'package:nexora_smart_dashboard/features/music/data/music_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MusicPlayerController extends ChangeNotifier {
  static const String _kFavoriteSongsKey = 'music_favorite_songs';

  final List<TrackItem> _tracks;
  final String stationLabel;
  final String qualityLabel;
  SharedPreferences? _prefs;

  int _currentIndex = 0;
  int _elapsedSeconds = 0;
  int? _realDurationSeconds;
  int _playRequestId = 0;
  bool _isPlaying = false;
  bool _showMiniPlayer = false;
  bool _isShuffleOn = false;
  bool _isRepeatOn = false;
  bool _hasLoadedSong = false;
  bool _audioUnavailable = false;
  bool _isDisposed = false;

  final Set<String> _favoriteTitles = {};
  Timer? _timer;
  AudioPlayer? _player;

  MusicPlayerController({
    required MusicSummary initialMusic,
    SharedPreferences? prefs,
  }) : _tracks = [initialMusic.currentTrack, ...initialMusic.upNext],
       stationLabel = initialMusic.stationLabel,
       qualityLabel = initialMusic.qualityLabel {
    _prefs = prefs;
    _loadSavedFavorites();
  }

  // Getters used by UI
  TrackItem get currentTrack => _tracks[_currentIndex];
  List<TrackItem> get allTracks => List.unmodifiable(_tracks);
  List<TrackItem> get upNext =>
      _tracks.where((track) => track != currentTrack).toList();
  List<TrackItem> get favoriteTracks =>
      _tracks.where((track) => _favoriteTitles.contains(track.title)).toList();

  bool get isPlaying => _isPlaying;
  bool get showMiniPlayer => _showMiniPlayer;
  bool get isFavorite => _favoriteTitles.contains(currentTrack.title);
  bool get isShuffleOn => _isShuffleOn;
  bool get isRepeatOn => _isRepeatOn;

  bool isTrackFavorite(TrackItem track) {
    return _favoriteTitles.contains(track.title);
  }

  int get totalSeconds {
    if (_realDurationSeconds != null && _realDurationSeconds! > 0) {
      return _realDurationSeconds!;
    }
    final parts = currentTrack.duration.split(':');
    if (parts.length != 2) return 180;
    final mins = int.tryParse(parts[0]) ?? 0;
    final secs = int.tryParse(parts[1]) ?? 0;
    final total = mins * 60 + secs;
    return total > 0 ? total : 180;
  }

  double get progress => (_elapsedSeconds / totalSeconds).clamp(0.0, 1.0);
  String get elapsedText => DateFormatter.formatSeconds(_elapsedSeconds);
  String get durationText {
    if (_realDurationSeconds != null && _realDurationSeconds! > 0) {
      return DateFormatter.formatSeconds(_realDurationSeconds!);
    }
    return currentTrack.duration;
  }

  // Play / Pause controls
  void togglePlay() {
    _isPlaying = !_isPlaying;
    if (_isPlaying) {
      _showMiniPlayer = true;
      _playSong();
    } else {
      _playRequestId++;
      _timer?.cancel();
      if (_player != null && !_audioUnavailable) {
        _player!.pause().catchError((_) {});
      }
    }
    notifyListeners();
  }

  void playTrack(TrackItem track) {
    final index = _tracks.indexOf(track);
    if (index == -1) return;
    _startNewTrack(index);
  }

  void nextTrack() {
    final step = (_isShuffleOn && _tracks.length > 1) ? 2 : 1;
    final nextIndex = (_currentIndex + step) % _tracks.length;
    _startNewTrack(nextIndex);
  }

  void previousTrack() {
    if (_elapsedSeconds > 5) {
      _elapsedSeconds = 0;
      if (_player != null && !_audioUnavailable) {
        _player!.seek(Duration.zero).catchError((_) {});
      }
      notifyListeners();
      return;
    }
    final prevIndex = (_currentIndex - 1 + _tracks.length) % _tracks.length;
    _startNewTrack(prevIndex);
  }

  void seek(double value) {
    _elapsedSeconds = (totalSeconds * value.clamp(0.0, 1.0)).round();
    if (_player != null && !_audioUnavailable) {
      _player!.seek(Duration(seconds: _elapsedSeconds)).catchError((_) {});
    }
    notifyListeners();
  }

  void dismissMiniPlayer() {
    _playRequestId++;
    _isPlaying = false;
    _showMiniPlayer = false;
    _hasLoadedSong = false;
    _timer?.cancel();
    if (_player != null && !_audioUnavailable) {
      _player!.stop().catchError((_) {});
    }
    notifyListeners();
  }

  void toggleShuffle() {
    _isShuffleOn = !_isShuffleOn;
    notifyListeners();
  }

  void toggleRepeat() {
    _isRepeatOn = !_isRepeatOn;
    notifyListeners();
  }

  // Favorite songs + storage
  void toggleFavorite() {
    toggleTrackFavorite(currentTrack);
  }

  void toggleTrackFavorite(TrackItem track) {
    if (_favoriteTitles.contains(track.title)) {
      _favoriteTitles.remove(track.title);
    } else {
      _favoriteTitles.add(track.title);
    }
    _saveFavorites();
    notifyListeners();
  }

  void setFavoriteTitles(Set<String> titles) {
    _favoriteTitles
      ..clear()
      ..addAll(titles);
    _saveFavorites();
    notifyListeners();
  }

  // Internal helpers
  void _startNewTrack(int index) {
    _currentIndex = index;
    _elapsedSeconds = 0;
    _realDurationSeconds = null;
    _hasLoadedSong = false;
    _isPlaying = true;
    _showMiniPlayer = true;
    _playSong();
    notifyListeners();
  }

  Future<void> _playSong() async {
    final requestId = ++_playRequestId;
    _startTimer();

    final path = currentTrack.audioPath;
    if (_audioUnavailable || path == null || path.isEmpty) return;

    try {
      final player = _getPlayer();
      if (player == null || _audioUnavailable) return;

      if (_hasLoadedSong) {
        await player.resume();
      } else {
        await player.stop();
        if (_isDisposed || !_isPlaying || requestId != _playRequestId) return;

        final assetSource = path.replaceFirst('assets/', '');
        await player.play(AssetSource(assetSource));
        _hasLoadedSong = true;
      }

      if (_isDisposed || !_isPlaying || requestId != _playRequestId) return;
      _timer?.cancel();
    } on MissingPluginException {
      _audioUnavailable = true;
    } catch (_) {
      // Keeps fallback timer running if audio asset fails to load
    }
  }

  AudioPlayer? _getPlayer() {
    if (_audioUnavailable) return null;
    if (_player != null) return _player;

    try {
      final player = AudioPlayer();
      player.setVolume(1.0).catchError((_) {
        _audioUnavailable = true;
      });

      player.onDurationChanged.listen((duration) {
        if (_isDisposed || duration.inSeconds <= 0) return;
        _realDurationSeconds = duration.inSeconds;
        notifyListeners();
      }, onError: (_) {});

      player.onPositionChanged.listen((position) {
        if (_isDisposed) return;
        if (position.inSeconds != _elapsedSeconds) {
          _elapsedSeconds = position.inSeconds;
          notifyListeners();
        }
      }, onError: (_) {});
      player.onPlayerComplete.listen((_) {
        if (_isDisposed) return;
        if (_isRepeatOn) {
          _hasLoadedSong = false;
          _startNewTrack(_currentIndex);
        } else {
          nextTrack();
        }
      }, onError: (_) {});

      _player = player;
      return player;
    } catch (_) {
      _audioUnavailable = true;
      return null;
    }
  }

  void _startTimer() {
    _timer?.cancel();
    if (!_isPlaying) return;

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_elapsedSeconds + 1 >= totalSeconds) {
        if (_isRepeatOn) {
          _elapsedSeconds = 0;
          notifyListeners();
        } else {
          nextTrack();
        }
      } else {
        _elapsedSeconds++;
        notifyListeners();
      }
    });
  }

  void _loadSavedFavorites() {
    final prefs = _prefs;
    if (prefs == null || !prefs.containsKey(_kFavoriteSongsKey)) return;
    final saved = prefs.getStringList(_kFavoriteSongsKey) ?? [];
    _favoriteTitles
      ..clear()
      ..addAll(saved);
  }

  Future<void> _saveFavorites() async {
    try {
      final prefs = _prefs ?? await SharedPreferences.getInstance();
      _prefs = prefs;
      await prefs.setStringList(_kFavoriteSongsKey, _favoriteTitles.toList());
    } catch (_) {}
  }

  @override
  void dispose() {
    _isDisposed = true;
    _playRequestId++;
    _timer?.cancel();
    _player?.dispose().catchError((_) {});
    super.dispose();
  }
}
