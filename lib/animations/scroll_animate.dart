import 'package:flutter/material.dart';

enum ScrollAnimationType { fadeUp, slideLeft, slideRight }

class ScrollAnimate extends StatefulWidget {
  final Widget child;
  final ScrollAnimationType type;
  final Duration duration;
  final bool once;

  const ScrollAnimate({
    super.key,
    required this.child,
    this.type = ScrollAnimationType.fadeUp,
    this.duration = const Duration(milliseconds: 700),
    this.once = true,
  });

  @override
  State<ScrollAnimate> createState() => _ScrollAnimateState();
}

class _ScrollAnimateState extends State<ScrollAnimate>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _offset;
  bool _played = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    _opacity = Tween(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Offset beginOffset;
    switch (widget.type) {
      case ScrollAnimationType.slideLeft:
        beginOffset = const Offset(-0.25, 0);
        break;
      case ScrollAnimationType.slideRight:
        beginOffset = const Offset(0.25, 0);
        break;
      default:
        beginOffset = const Offset(0, 0.25);
    }

    _offset = Tween(
      begin: beginOffset,
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
  }

  void _checkVisibility() {
    if (_played && widget.once) return;

    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;

    final position = renderBox.localToGlobal(Offset.zero);
    final screenHeight = MediaQuery.of(context).size.height;

    if (position.dy < screenHeight * 0.85) {
      _controller.forward();
      _played = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkVisibility());

    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _offset, child: widget.child),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
