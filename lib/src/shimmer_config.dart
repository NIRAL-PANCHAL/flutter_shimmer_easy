import 'package:flutter/material.dart';

/// Controls the visual appearance and behavior of shimmer loading.
@immutable
class ShimmerConfig {
  const ShimmerConfig({
    this.baseColor = const Color(0xFFE0E0E0),
    this.highlightColor = const Color(0xFFF5F5F5),
    this.duration = const Duration(milliseconds: 1500),
    this.direction = ShimmerDirection.ltr,
    this.borderRadius = BorderRadius.zero,
    this.enabled = true,
  });

  /// The neutral background color of the shimmer.
  final Color baseColor;

  /// The bright moving highlight color.
  final Color highlightColor;

  /// Full cycle duration of the shimmer animation.
  final Duration duration;

  /// Direction the highlight travels.
  final ShimmerDirection direction;

  /// Rounded corners for the shimmer overlay.
  final BorderRadius borderRadius;

  /// Set to false to render the real child with no shimmer.
  final bool enabled;

  /// A dark-mode friendly preset.
  static const ShimmerConfig dark = ShimmerConfig(
    baseColor: Color(0xFF2A2A2A),
    highlightColor: Color(0xFF3D3D3D),
  );

  /// A subtle preset for light cards.
  static const ShimmerConfig soft = ShimmerConfig(
    baseColor: Color(0xFFF0F0F0),
    highlightColor: Color(0xFFFFFFFF),
    duration: Duration(milliseconds: 1800),
  );

  ShimmerConfig copyWith({
    Color? baseColor,
    Color? highlightColor,
    Duration? duration,
    ShimmerDirection? direction,
    BorderRadius? borderRadius,
    bool? enabled,
  }) {
    return ShimmerConfig(
      baseColor: baseColor ?? this.baseColor,
      highlightColor: highlightColor ?? this.highlightColor,
      duration: duration ?? this.duration,
      direction: direction ?? this.direction,
      borderRadius: borderRadius ?? this.borderRadius,
      enabled: enabled ?? this.enabled,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ShimmerConfig &&
        other.baseColor == baseColor &&
        other.highlightColor == highlightColor &&
        other.duration == duration &&
        other.direction == direction &&
        other.borderRadius == borderRadius &&
        other.enabled == enabled;
  }

  @override
  int get hashCode => Object.hash(
    baseColor,
    highlightColor,
    duration,
    direction,
    borderRadius,
    enabled,
  );
}

/// The direction the shimmer highlight travels.
enum ShimmerDirection {
  /// Left to right (default).
  ltr,

  /// Right to left.
  rtl,

  /// Top to bottom.
  ttb,

  /// Bottom to top.
  btt,
}
