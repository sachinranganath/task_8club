import 'dart:io';
import 'package:camerawesome/camerawesome_plugin.dart';
import 'package:camerawesome/pigeon.dart';
import 'package:flutter/material.dart';
import 'package:task_8club/widgets/custom_scaffold.dart';

class VideoRecordingScreen extends StatefulWidget {
  const VideoRecordingScreen({super.key});

  static Future<File?> startRecording(BuildContext context) async {
    final route = MaterialPageRoute<File>(
      builder: (_) => VideoRecordingScreen(),
    );
    return await Navigator.of(context).push(route);
  }

  @override
  State<VideoRecordingScreen> createState() => _VideoRecordingScreenState();
}

class _VideoRecordingScreenState extends State<VideoRecordingScreen>
    with SingleTickerProviderStateMixin {
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      extendsBehindAppBar: true,
      body: CameraAwesomeBuilder.awesome(
        onMediaCaptureEvent: onMediaEvent,
        saveConfig: SaveConfig.video(
          videoOptions: VideoOptions(
            enableAudio: true,
            ios: CupertinoVideoOptions(fps: 10),
            android: AndroidVideoOptions(
              bitrate: 6000000,
              fallbackStrategy: QualityFallbackStrategy.lower,
            ),
          ),
        ),
        sensorConfig: SensorConfig.single(
          aspectRatio: CameraAspectRatios.ratio_16_9,
          sensor: Sensor.position(SensorPosition.front),
        ),
        previewAlignment: Alignment.center,
        previewFit: CameraPreviewFit.contain,
        topActionsBuilder: (state) {
          return AwesomeTopActions(
            state: state,
            padding: EdgeInsets.only(right: 16, top: 16, left: 8),
            children: [CloseButton()],
          );
        },
        bottomActionsBuilder: (state) {
          return AwesomeBottomActions(
            state: state,
            left: SizedBox(),
            right: SizedBox(),
          );
        },
      ),
    );
  }

  void onMediaCaptureSuccess(MediaCapture mediaCapture) {
    mediaCapture.captureRequest.when(
      single: (single) {
        final xFile = single.file;
        if (xFile == null) return;
        Navigator.of(context).pop(File(xFile.path));
      },
    );
  }

  void onMediaEvent(MediaCapture event) {
    switch ((event.status, event.isPicture, event.isVideo)) {
      case (MediaCaptureStatus.capturing, false, true):
        debugPrint('Capturing video...');
      case (MediaCaptureStatus.success, false, true):
        onMediaCaptureSuccess(event);
      case (MediaCaptureStatus.failure, false, true):
        debugPrint('Failed to capture video: ${event.exception}');
      default:
        debugPrint('Unknown event: $event');
    }
  }
}
