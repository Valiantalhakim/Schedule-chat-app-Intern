import 'package:flutter/material.dart';

class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.child,
  });

  final Widget child;

  static const double _contentWidth = 532;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final contentWidth = availableWidth < 320
            ? 320.0
            : (availableWidth > _contentWidth ? _contentWidth : availableWidth);
        final scale = contentWidth / _contentWidth;

        return Center(
          child: SizedBox(
            width: contentWidth,
            child: _AuthScaleScope(
              scale: scale,
              child: child,
            ),
          ),
        );
      },
    );
  }
}

class _AuthScaleScope extends InheritedWidget {
  const _AuthScaleScope({
    required this.scale,
    required super.child,
  });

  final double scale;

  static double of(BuildContext context) {
    final scope =
        context.dependOnInheritedWidgetOfExactType<_AuthScaleScope>();

    return scope?.scale ?? 1;
  }

  @override
  bool updateShouldNotify(_AuthScaleScope oldWidget) {
    return oldWidget.scale != scale;
  }
}

extension AuthScaleX on BuildContext {
  double authScale(double value) => value * _AuthScaleScope.of(this);
}
