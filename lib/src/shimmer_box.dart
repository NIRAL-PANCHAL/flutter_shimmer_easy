import 'package:flutter/material.dart';

import 'shimmer_config.dart';
import 'shimmer_painter.dart';

/// Wraps any widget with a shimmer skeleton loading overlay.
///
/// The shimmer auto-sizes to the child's layout.
/// Set `config.enabled: false` to show the real child.
class ShimmerBox extends StatefulWidget {
  const ShimmerBox({
    super.key,
    required this.child,
    this.config = const ShimmerConfig(),
    this.width,
    this.height,
  });

  /// The real content shown when shimmer is disabled.
  final Widget child;

  /// Visual configuration of the shimmer effect.
  final ShimmerConfig config;

  /// Optional width for cases where child has no intrinsic width.
  final double? width;

  /// Optional height for cases where child has no intrinsic height.
  final double? height;

  /// Convenience constructor to explicitly disable shimmer.
  factory ShimmerBox.loaded({
    Key? key,
    required Widget child,
    double? width,
    double? height,
  }) {
    return ShimmerBox(
      key: key,
      child: child,
      width: width,
      height: height,
      config: const ShimmerConfig(enabled: false),
    );
  }

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.config.duration,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);

    if (widget.config.enabled) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant ShimmerBox oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.config.duration != widget.config.duration) {
      _controller.duration = widget.config.duration;
      if (widget.config.enabled) {
        _controller
          ..reset()
          ..repeat();
      }
    }

    if (oldWidget.config.enabled != widget.config.enabled) {
      if (widget.config.enabled) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.config.enabled) {
      return widget.child;
    }

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: Stack(
        fit: StackFit.passthrough,
        children: <Widget>[
          Opacity(
            opacity: 0,
            child: widget.child,
          ),
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, _) {
                return CustomPaint(
                  painter: ShimmerPainter(
                    config: widget.config,
                    progress: _animation.value,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
