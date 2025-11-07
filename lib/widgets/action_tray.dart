import 'package:flutter/material.dart';

class ActionTray extends StatelessWidget {
  final VoidCallback onMicTap;
  final VoidCallback onVideoTap;
  final bool allowAudio;
  final bool allowVideo;

  const ActionTray({
    super.key,
    required this.onMicTap,
    required this.onVideoTap,
    this.allowAudio = true,
    this.allowVideo = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;

    
    final radius = BorderRadius.circular(12);
    return Container(
      height: 52,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [cs.surface.withOpacity(0.90), cs.surface.withOpacity(1.00)],
        ),
        border: Border.all(color: cs.onSurface.withOpacity(0.12)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (allowAudio)
            _iconButton(context: context, icon: Icons.mic, onTap: onMicTap),
          if (allowAudio && allowVideo)
            _divider(color: cs.onSurface.withOpacity(0.12)),
          if (allowVideo)
            _iconButton(
              context: context,
              icon: Icons.videocam,
              onTap: onVideoTap,
            ),
        ],
      ),
    );
  }

  Widget _divider({required Color color}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6),
      child: SizedBox(
        height: 28,
        child: VerticalDivider(width: 1, thickness: 1, color: color),
      ),
    );
  }

  Widget _iconButton({
    required BuildContext context,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    final cs = Theme.of(context).colorScheme;

 
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        splashColor: cs.primary.withOpacity(0.20),
        highlightColor: Colors.transparent,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 22, color: cs.onSurface.withOpacity(0.92)),
        ),
      ),
    );
  }
}
