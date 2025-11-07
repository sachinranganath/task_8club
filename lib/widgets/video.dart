import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';
import 'package:task_8club/app_theme.dart';
import 'package:task_8club/model/media.dart';
import 'package:video_player/video_player.dart';

class VideoWidget extends StatelessWidget {
  final Video video;
  final VoidCallback onRemove;

  const VideoWidget({super.key, required this.video, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: video.videoController,
      builder: (context, child) {
        return Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.white24),
          ),
          child: Row(
            spacing: 16,
            children: [
              buildThumbnail(),
              Expanded(child: buildTitleAndDuration(context)),
              IconButton(
                onPressed: onRemove,
                icon: Icon(FeatherIcons.trash2, color: Color(0xFF5961FF)),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget buildThumbnail() {
    final background = VideoPlayer(video.videoController);

    return Container(
      width: 60,
      height: 60,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(child: background),
          Positioned.fill(child: ColoredBox(color: Colors.black38)),
          Icon(Icons.play_circle_fill, color: Colors.white),
        ],
      ),
    );
  }

  Widget buildTitleAndDuration(BuildContext context) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: 'Video Recorded ',
            style: TextTheme.of(
              context,
            ).bodyLarge?.copyWith(color: AppColors.text1),
          ),
          TextSpan(text: ' • '),
          TextSpan(text: video.formattedDuration),
        ],
      ),
    );
  }
}
