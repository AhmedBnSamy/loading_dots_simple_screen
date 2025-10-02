import 'package:flutter/material.dart';

class LoadingDots extends StatefulWidget {
  final double dotSize;
  final Color dotColor;
  final Duration animationDuration;

  const LoadingDots({
    Key? key,
    this.dotSize = 200.0,
    this.dotColor = Colors.blue,
    this.animationDuration = const Duration(milliseconds: 800),
  }) : super(key: key);

  @override
  _LoadingDotsState createState() => _LoadingDotsState();
}

class _LoadingDotsState extends State<LoadingDots> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _opacityAnimations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration * 2, // Total duration for 3 dots
    )..repeat();

    // Define intervals for sequential animation
    _scaleAnimations = [
      _createScaleAnimation(0.0, 0.33),
      _createScaleAnimation(0.33, 0.66),
      _createScaleAnimation(0.66, 1.0),
    ];

    _opacityAnimations = [
      _createOpacityAnimation(0.0, 0.33),
      _createOpacityAnimation(0.33, 0.66),
      _createOpacityAnimation(0.66, 1.0),
    ];
  }

  Animation<double> _createScaleAnimation(double begin, double end) {
    return Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(begin, end, curve: Curves.easeInOut),
      ),
    );
  }

  Animation<double> _createOpacityAnimation(double begin, double end) {
    return Tween<double>(begin: 1.0, end: 0.3).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Interval(begin, end, curve: Curves.easeInOut),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Opacity(
              opacity: _opacityAnimations[index].value,
              child: Transform.scale(
                scale: _scaleAnimations[index].value,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 3.0),
                  width: widget.dotSize,
                  height: widget.dotSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.dotColor,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}