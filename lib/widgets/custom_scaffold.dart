import 'package:flutter/material.dart';

class CustomScaffold extends StatelessWidget {
  final Widget body;
  final bool extendsBehindAppBar;
  final PreferredSizeWidget? appBar;
  final Widget? bottomNavigationBar;

  const CustomScaffold({
    super.key,
    required this.body,
    this.appBar,
    this.bottomNavigationBar,
    this.extendsBehindAppBar = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: FocusScope.of(context).unfocus,
      child: Scaffold(
        appBar: appBar,
        bottomNavigationBar: buildBottomNavbar(),
        extendBodyBehindAppBar: extendsBehindAppBar,
        body: Stack(
          children: [
            Positioned.fill(child: buildBackground()),
            Positioned.fill(child: body),
          ],
        ),
      ),
    );
  }

  Widget buildBackground() {
    return Opacity(
      opacity: 0.4,
      child: Image.asset('assets/background_image.png', fit: BoxFit.fitWidth),
    );
  }

  Widget? buildBottomNavbar() {
    if (bottomNavigationBar == null) return null;
    return SafeArea(child: bottomNavigationBar!);
  }
}
