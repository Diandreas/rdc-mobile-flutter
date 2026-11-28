import 'package:flutter/material.dart';
import '../../../data/services/ticker_service.dart';

class ScrollingTicker extends StatefulWidget {
  final TickerConfig config;

  const ScrollingTicker({super.key, required this.config});

  @override
  State<ScrollingTicker> createState() => _ScrollingTickerState();
}

class _ScrollingTickerState extends State<ScrollingTicker>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _textWidth = 0;
  static const double _height = 34.0;
  static const double _gap = 80.0; // space between repetitions

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) => _measure());
  }

  @override
  void didUpdateWidget(ScrollingTicker old) {
    super.didUpdateWidget(old);
    if (old.config.text != widget.config.text ||
        old.config.speed != widget.config.speed) {
      _measure();
    }
  }

  void _measure() {
    if (!mounted) return;
    final tp = TextPainter(
      text: TextSpan(
        text: widget.config.text,
        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    _textWidth = tp.width;

    final loopDist = _textWidth + _gap;
    final durationMs = (loopDist / widget.config.speed * 1000).round();
    _controller.stop();
    _controller.duration = Duration(milliseconds: durationMs);
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Color _parseColor(String hex, Color fallback) {
    try {
      final cleaned = hex.replaceAll('#', '');
      return Color(int.parse('FF$cleaned', radix: 16));
    } catch (_) {
      return fallback;
    }
  }

  @override
  Widget build(BuildContext context) {
    final bgColor = _parseColor(widget.config.backgroundColor, const Color(0xFF003f7f));
    final txtColor = _parseColor(widget.config.textColor, Colors.white);

    return Container(
      height: _height,
      color: bgColor,
      child: Row(
        children: [
          // Static icon prefix
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.campaign_outlined, color: txtColor, size: 16),
          ),
          // Thin separator
          Container(width: 1, height: 18, color: txtColor.withValues(alpha: 0.4)),
          // Scrolling text
          Expanded(
            child: ClipRect(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final screenW = constraints.maxWidth;
                      final loopDist = _textWidth + _gap;
                      // Start just off the right edge, loop seamlessly
                      final x = screenW - loopDist * _controller.value;

                      return Stack(
                        children: [
                          _textWidget(x, txtColor),
                          _textWidget(x + loopDist, txtColor),
                        ],
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _textWidget(double x, Color color) {
    return Positioned(
      left: x,
      top: 0,
      bottom: 0,
      child: Center(
        child: Text(
          widget.config.text,
          style: TextStyle(
            color: color,
            fontSize: 13,
            fontWeight: FontWeight.w500,
            letterSpacing: 0.3,
          ),
          maxLines: 1,
        ),
      ),
    );
  }
}
