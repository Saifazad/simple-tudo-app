import 'package:flutter/material.dart';

class ResponsiveLayouts extends StatelessWidget {
  Widget mobile;
  Widget tablet;
  Widget desktop;
  ResponsiveLayouts({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        if (constraint.maxWidth < 600) {
          return mobile;
        } else if (constraint.maxWidth < 1100) {
          return tablet;
        } else {
          return desktop;
        }
      },
    );
  }
}
