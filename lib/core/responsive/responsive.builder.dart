import 'package:flutter/material.dart';
import 'package:pdfstand/core/responsive/size_config.dart';

/// Created by Balaji Malathi on 6/22/2025 at 17:02.
class ResponsiveBuilder extends StatefulWidget {
  final Widget child;

  const ResponsiveBuilder({super.key, required this.child});

  @override
  State<ResponsiveBuilder> createState() => _ResponsiveBuilderState();
}

class _ResponsiveBuilderState extends State<ResponsiveBuilder> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraint) {
        return OrientationBuilder(
          builder: (context, orientation) {
            SizeConfig().init(constraint, orientation);
            return widget.child;
          },
        );
      },
    );
  }
}
