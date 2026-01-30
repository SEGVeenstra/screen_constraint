import 'package:flutter/material.dart';

class ScreenConstraint extends StatelessWidget {
  const ScreenConstraint({super.key, required this.width, required this.child});

  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return InheritedScreenConstraint(width: width, child: child);
  }

  static double of(BuildContext context) {
    final inherited = context.dependOnInheritedWidgetOfExactType<InheritedScreenConstraint>();
    if (inherited == null) {
      throw FlutterError(
        'ScreenConstraint.of() called with a context that does not contain a ScreenConstraint.',
      );
    }
    return inherited.width;
  }
}

class InheritedScreenConstraint extends InheritedWidget {
  const InheritedScreenConstraint({super.key, required super.child, required this.width});

  final double width;

  @override
  bool updateShouldNotify(covariant InheritedScreenConstraint oldWidget) {
    return oldWidget.width != width;
  }
}
