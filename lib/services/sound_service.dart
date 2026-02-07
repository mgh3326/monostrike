import 'package:audioplayers/audioplayers.dart';

/// Enum representing all game sound effects
enum GameSound { tap, delete, clear, strike, ball, out, win }

/// Singleton service for managing game audio effects
class SoundService {
  // Singleton pattern
  static final SoundService _instance = SoundService._internal();
  factory SoundService() => _instance;
  SoundService._internal();

  // Audio player instance
  final AudioPlayer _player = AudioPlayer();

  // Map of sound types to asset paths
  static const Map<GameSound, String> _soundPaths = {
    GameSound.tap: 'assets/audio/tap.mp3',
    GameSound.delete: 'assets/audio/delete.mp3',
    GameSound.clear: 'assets/audio/clear.mp3',
    GameSound.strike: 'assets/audio/strike.mp3',
    GameSound.ball: 'assets/audio/ball.mp3',
    GameSound.out: 'assets/audio/out.mp3',
    GameSound.win: 'assets/audio/win.mp3',
  };

  bool _isInitialized = false;

  /// Initialize the sound service and preload all audio assets
  Future<void> init() async {
    if (_isInitialized) return;

    try {
      // Set player mode to low latency for immediate UI feedback
      await _player.setPlayerMode(PlayerMode.lowLatency);

      // Preload all sounds to avoid delay on first play
      for (final sound in GameSound.values) {
        final assetPath = _soundPaths[sound]!;
        try {
          await _player.setSourceAsset(assetPath);
        } catch (e) {
          // Silently ignore missing files - game works without audio
          // User can add files later
          continue;
        }
      }

      _isInitialized = true;
    } catch (e) {
      // Silent failure - game continues without audio
      // This ensures graceful degradation
      _isInitialized = false;
    }
  }

  /// Play a sound effect immediately (fire-and-forget)
  ///
  /// Returns immediately without awaiting playback completion.
  /// If initialization failed or sound is missing, does nothing.
  void play(GameSound sound) {
    if (!_isInitialized) return;

    final assetPath = _soundPaths[sound];
    if (assetPath == null) return;

    // Fire-and-forget: play without awaiting
    _player.play(AssetSource(assetPath)).catchError((e) {
      // Silently ignore playback errors
    });
  }
}
