import 'package:flutter/material.dart';
import 'package:screen_constraint/screen_constraint/screen_constraint.dart';

class ConstrainedScreen extends StatelessWidget {
  const ConstrainedScreen({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: ScreenConstraint.of(context)),
        child: child,
      ),
    );
  }
}
