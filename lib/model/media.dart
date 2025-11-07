import 'dart:io';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:video_player/video_player.dart';

class Video {
  final File file;
  Video(this.file);

  late final _controller = VideoPlayerController.file(file)..initialize();
  VideoPlayerController get videoController => _controller;

  String get formattedDuration {
    final duration = _controller.value.duration;
    final min = duration.inMinutes;
    final secs = duration.inSeconds % 60;
    return '$min:${secs.toString().padLeft(2, '0')}';
  }

  void dispose() {
    _controller.dispose();
  }
}

class Audio {
  final _controller = RecorderController()..record();

  bool get isRecording => _controller.isRecording;
  RecorderController get recorderController => _controller;

  String get formattedDuration {
    final min = _controller.elapsedDuration.inMinutes;
    final secs = _controller.elapsedDuration.inSeconds % 60;
    return '$min:${secs.toString().padLeft(2, '0')}';
  }

  Future<void> toggleRecording() async {
    if (isRecording) {
      await _controller.pause();
    } else {
      await _controller.record();
    }
  }

  void dispose() {
    _controller
      ..stop()
      ..dispose();
  }
}
