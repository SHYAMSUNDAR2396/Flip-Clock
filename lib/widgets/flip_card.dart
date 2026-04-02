import 'dart:math';
import 'package:flutter/material.dart';
import 'dot_matrix_painter.dart';
import '../utils/responsive_layout.dart';

class FlipCard extends StatefulWidget {
  final String value;
  final TextStyle? textStyle;
  final double width;
  final double height;

  const FlipCard({
    super.key,
    required this.value,
    this.textStyle,
    this.width = 140,
    this.height = 160,
  });

  @override
  State<FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<FlipCard> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  String _currentValue = '';
  String _previousValue = '';

  @override
  void initState() {
    super.initState();
    _currentValue = widget.value;
    _previousValue = widget.value;
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _animation = Tween<double>(begin: 0, end: pi).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant FlipCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _previousValue = oldWidget.value;
      _currentValue = widget.value;
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        bool isFirstHalf = _animation.value < pi / 2;
        return SizedBox(
          width: widget.width,
          height: widget.height,
          child: Stack(
            children: [
              // Background Top
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: widget.height / 2,
                child: _buildHalf(isTop: true, value: _currentValue),
              ),
              // Background Bottom
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: widget.height / 2,
                child: _buildHalf(isTop: false, value: _previousValue),
              ),
              // Flipping Top
              if (isFirstHalf)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: widget.height / 2,
                  child: Transform(
                    alignment: Alignment.bottomCenter,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.002)
                      ..rotateX(_animation.value),
                    child: _buildHalf(isTop: true, value: _previousValue),
                  ),
                ),
              // Flipping Bottom
              if (!isFirstHalf)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  height: widget.height / 2,
                  child: Transform(
                    alignment: Alignment.topCenter,
                    transform: Matrix4.identity()
                      ..setEntry(3, 2, 0.002)
                      ..rotateX(_animation.value - pi),
                    child: _buildHalf(isTop: false, value: _currentValue),
                  ),
                ),
              // Split Line
              Positioned(
                top: (widget.height / 2) - 1,
                left: 0,
                right: 0,
                height: 2,
                child: Container(
                  color: const Color(0xFF0E0E0E),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHalf({required bool isTop, required String value}) {
    return ClipRect(
      child: OverflowBox(
        alignment: isTop ? Alignment.topCenter : Alignment.bottomCenter,
        minWidth: widget.width,
        maxWidth: widget.width,
        minHeight: widget.height,
        maxHeight: widget.height,
        child: Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            color: const Color(0xFF1F1F1F), // surface_container
            borderRadius: BorderRadius.circular(16.s(context)),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              if (isTop) // Dot Matrix only on top half
                CustomPaint(
                  painter: DotMatrixPainter(),
                ),
              Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    value,
                    style: widget.textStyle ?? Theme.of(context).textTheme.displayLarge?.copyWith(fontSize: 96.s(context)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
