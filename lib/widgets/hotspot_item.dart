import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:task_8club/model/hotspot.dart';

class HotspotItem extends StatefulWidget {
  final bool isSelected;
  final Hotspot hotspot;
  final VoidCallback onTap;

  const HotspotItem({
    super.key,
    required this.isSelected,
    required this.hotspot,
    required this.onTap,
  });

  @override
  State<HotspotItem> createState() => _HotspotItemState();
}

class _HotspotItemState extends State<HotspotItem> {
  late final angle = randomDouble(-0.02, 0.02);

  @override
  Widget build(BuildContext context) {
    final colorFilter = widget.isSelected
        ? ColorFilter.mode(Colors.transparent, BlendMode.multiply)
        : ColorFilter.mode(Colors.grey, BlendMode.saturation);

    final child = InkWell(
      onTap: widget.onTap,
      child: ClipRRect(
        child: ColorFiltered(
          colorFilter: colorFilter,
          child: Image.network(
            widget.hotspot.imageUrl,
            fit: BoxFit.fill,
            height: 96,
            width: 96,
          ),
        ),
      ),
    );

    return Transform.rotate(angle: math.pi * angle, child: child);
  }

  double randomDouble(double min, double max) {
    return (math.Random().nextDouble() * (max - min) + min);
  }
}
