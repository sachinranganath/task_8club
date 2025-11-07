import 'package:flutter/material.dart';
import 'package:flutter_feather_icons/flutter_feather_icons.dart';

class PrimaryButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isEnabled;

  const PrimaryButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isEnabled = true,
  });

  @override
  State<PrimaryButton> createState() => _PrimaryButtonState();
}

class _PrimaryButtonState extends State<PrimaryButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pressCtrl;
  double _pressOpacity = 0.0;

  @override
  void initState() {
    super.initState();
    _pressCtrl =
        AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 160),
          reverseDuration: const Duration(milliseconds: 240),
        )..addListener(() {
          setState(() => _pressOpacity = _pressCtrl.value * 0.22);
        });
  }

  @override
  void dispose() {
    _pressCtrl.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails d) {
    if (widget.isEnabled) _pressCtrl.forward();
  }

  void _onTapUp(TapUpDetails d) {
    if (widget.isEnabled) _pressCtrl.reverse();
  }

  void _onTapCancel() {
    if (widget.isEnabled) _pressCtrl.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(14);

    final gradTopEnabled = const Color(0xFF3A3A3C);
    final gradBottomEnabled = const Color(0xFF1A1A1C);
    final gradTopDisabled = const Color(0xFF2A2A2C);
    final gradBottomDisabled = const Color(0xFF151517);

    final borderEnabled = Colors.white.withOpacity(0.14);
    final borderDisabled = Colors.white.withOpacity(0.08);

    final textEnabled = Colors.white.withOpacity(0.95);
    final textDisabled = Colors.white.withOpacity(0.45);

    final shadowEnabled = <BoxShadow>[
      BoxShadow(
        color: Colors.black.withOpacity(0.55),
        blurRadius: 20,
        offset: const Offset(0, 10),
      ),
      BoxShadow(
        color: Colors.white.withOpacity(0.06),
        blurRadius: 2,
        spreadRadius: -2,
        offset: const Offset(0, 1),
      ),
    ];
    final shadowDisabled = <BoxShadow>[
      BoxShadow(
        color: Colors.black.withOpacity(0.35),
        blurRadius: 12,
        offset: const Offset(0, 6),
      ),
    ];

    return SizedBox(
      height: 56,
      width: double.infinity,
      child: GestureDetector(
        onTapDown: _onTapDown,
        onTapUp: _onTapUp,
        onTapCancel: _onTapCancel,
        onTap: widget.isEnabled ? widget.onPressed : null,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 240),
              curve: Curves.easeOutCubic,
              decoration: BoxDecoration(
                borderRadius: radius,
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: widget.isEnabled
                      ? [gradTopEnabled, gradBottomEnabled]
                      : [gradTopDisabled, gradBottomDisabled],
                ),
                border: Border.all(
                  color: widget.isEnabled ? borderEnabled : borderDisabled,
                  width: 1,
                ),
                boxShadow: widget.isEnabled ? shadowEnabled : shadowDisabled,
              ),
            ),

            IgnorePointer(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 240),
                curve: Curves.easeOutCubic,
                decoration: BoxDecoration(
                  borderRadius: radius,
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    stops: const [0.0, 0.55, 1.0],
                    colors: [
                      Colors.white.withOpacity(widget.isEnabled ? 0.10 : 0.06),
                      Colors.transparent,
                      Colors.white.withOpacity(widget.isEnabled ? 0.03 : 0.015),
                    ],
                  ),
                ),
              ),
            ),

            IgnorePointer(
              child: AnimatedOpacity(
                opacity: _pressOpacity,
                duration: const Duration(milliseconds: 100),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.16),
                    borderRadius: radius,
                  ),
                ),
              ),
            ),

            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.label,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: widget.isEnabled ? textEnabled : textDisabled,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    FeatherIcons.arrowRight,
                    size: 22,
                    color: widget.isEnabled ? textEnabled : textDisabled,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
