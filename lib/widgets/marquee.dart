import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';

/// An endlessly scrolling line of text, used for the ribbon across the
/// portrait. Stops moving when the OS asks for reduced motion.
class Marquee extends StatefulWidget {
  final String text;
  final TextStyle style;

  /// Logical pixels per second.
  final double speed;

  const Marquee({
    super.key,
    required this.text,
    required this.style,
    this.speed = 40,
  });

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final _seconds = ValueNotifier<double>(0);

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(
      (elapsed) => _seconds.value = elapsed.inMicroseconds / 1e6,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (reduceMotion && _ticker.isActive) _ticker.stop();
    if (!reduceMotion && !_ticker.isActive) _ticker.start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _seconds.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final segment = widget.text;
    final painter = TextPainter(
      text: TextSpan(text: segment, style: widget.style),
      textDirection: Directionality.of(context),
      maxLines: 1,
    )..layout();
    final segW = painter.width;
    final segH = painter.height;
    painter.dispose();
    if (segW <= 0) return const SizedBox.shrink();

    return SizedBox(
      height: segH,
      child: ClipRect(
        child: LayoutBuilder(
          builder: (context, c) {
            final count = (c.maxWidth / segW).ceil() + 2;
            return ValueListenableBuilder<double>(
              valueListenable: _seconds,
              builder: (context, t, child) {
                final dx = (t * widget.speed) % segW;
                return Transform.translate(
                  offset: Offset(-dx, 0),
                  child: child,
                );
              },
              child: OverflowBox(
                alignment: Alignment.centerLeft,
                minWidth: 0,
                maxWidth: double.infinity,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  textDirection: TextDirection.ltr,
                  children: [
                    for (var i = 0; i < count; i++)
                      Text(segment, style: widget.style, maxLines: 1),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
