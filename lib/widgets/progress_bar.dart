import 'package:flutter/material.dart';

class ProgressWithMarker extends StatelessWidget {
  final double progress; // 0..1
  const ProgressWithMarker({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final double p = progress.clamp(0.0, 1.0);
    final percent = (p * 100).round();

    final scheme = Theme.of(context).colorScheme;

    // Инверсия: тёмный трек, светлая заливка
    final trackColor = scheme.surfaceContainerHigh;
    final fillColor = scheme.onSurface; // обычно светлый в dark-теме

    final markerStyle = Theme.of(context).textTheme.bodyLarge;

    const barHeight = 18.0;
    const barBottom = 8.0;
    const gapAboveBar = 4.0;
    const markerHalfWidth = 20.0;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final fillW = w * p;

          final x = (p * w).clamp(markerHalfWidth, w - markerHalfWidth);

          return SizedBox(
            height: 72,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                // Полоса (квадратная, чуть выше)
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: barBottom,
                  child: SizedBox(
                    height: barHeight,
                    child: Stack(
                      children: [
                        Positioned.fill(child: ColoredBox(color: trackColor)),
                        Positioned(
                          left: 0,
                          top: 0,
                          bottom: 0,
                          width: fillW, // <-- вот тут гарантированная заливка
                          child: ColoredBox(color: fillColor),
                        ),
                      ],
                    ),
                  ),
                ),

                // Маркер
                Positioned(
                  left: x - markerHalfWidth,
                  bottom: barBottom + barHeight + gapAboveBar,
                  child: SizedBox(
                    width: markerHalfWidth * 2,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('$percent%', style: markerStyle, textAlign: TextAlign.center),
                        const Icon(Icons.arrow_drop_down, size: 22, color: Colors.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
