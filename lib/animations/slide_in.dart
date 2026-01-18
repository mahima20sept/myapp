import 'package:flutter/material.dart';

enum SlideFrom { left, right }

class SlideIn extends StatefulWidget {
  final Widget child;
  final SlideFrom from;
  final Duration duration;

  const SlideIn({
    super.key,
    required this.child,
    required this.from,
    this.duration = const Duration(milliseconds: 800),
  });

  @override
  State<SlideIn> createState() => _SlideInState();
}

class _SlideInState extends State<SlideIn> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);

    _offset = Tween(
      begin: widget.from == SlideFrom.left
          ? const Offset(-0.3, 0)
          : const Offset(0.3, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(position: _offset, child: widget.child);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
