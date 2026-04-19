import 'package:flutter/material.dart';

@immutable
class BuildResultCardTheme extends ThemeExtension<BuildResultCardTheme> {
  final TextStyle normal;
  final TextStyle highlight;

  const BuildResultCardTheme({
    required this.normal,
    required this.highlight,
  });

  @override
  BuildResultCardTheme copyWith({TextStyle? normal, TextStyle? highlight}) {
    return BuildResultCardTheme(
      normal: normal ?? this.normal,
      highlight: highlight ?? this.highlight,
    );
  }

  @override
  BuildResultCardTheme lerp(ThemeExtension<BuildResultCardTheme>? other, double t) {
    if (other is! BuildResultCardTheme) return this;
    return BuildResultCardTheme(
      normal: TextStyle.lerp(normal, other.normal, t)!,
      highlight: TextStyle.lerp(highlight, other.highlight, t)!,
    );
  }
}
