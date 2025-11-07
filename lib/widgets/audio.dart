import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:task_8club/model/media.dart';

class AudioWidget extends StatelessWidget {
  final Audio audio;
  final VoidCallback onRemove;

  const AudioWidget({super.key, required this.audio, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    final controller = audio.recorderController;
    const brandColor = Color(0xFF5961FF);

    return ListenableBuilder(
      listenable: controller,
      builder: (context, child) {
        final isRecording = controller.isRecording;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.white30),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    isRecording ? 'Recording Audio...' : 'Audio Recorded',
                    style: const TextStyle(color: Colors.white),
                  ),
                  const SizedBox(width: 8),
                  if (!isRecording)
                    Text(
                      audio.formattedDuration,
                      style: const TextStyle(color: Colors.white70),
                    ),
                  const Spacer(),
                  if (!isRecording)
                    IconButton(
                      onPressed: onRemove,
                      icon: const Icon(FeatherIcons.trash2, color: brandColor),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  IconButton.filled(
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.all(brandColor),
                    ),
                    onPressed: audio.toggleRecording,
                    icon: Icon(
                      isRecording ? Icons.done_rounded : Icons.play_arrow,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: AudioWaveforms(
                      waveStyle: const WaveStyle(
                        waveThickness: 6,
                        extendWaveform: true,
                        showMiddleLine: false,
                        waveColor: Colors.white,
                      ),
                      size: const Size(double.infinity, 50),
                      recorderController: controller,
                    ),
                  ),
                  if (isRecording)
                    Text(
                      audio.formattedDuration,
                      style: const TextStyle(color: Colors.white),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
