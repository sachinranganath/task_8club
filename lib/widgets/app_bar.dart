import 'package:flutter/material.dart';
import 'package:task_8club/widgets/progress_bar.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final double? progress;
  final Widget? trailingAction;

  const CustomAppBar({super.key, this.progress, this.trailingAction});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      scrolledUnderElevation: 0,
      title: buildProgress(),
      actions: [?trailingAction],
    );
  }

  Widget? buildProgress() {
    if (progress == null) return null;
    return SizedBox(
      width: double.infinity,
      child: WavyProgressBar(progress: progress!),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
