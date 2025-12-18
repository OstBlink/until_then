import 'dart:async';
import 'package:provider/provider.dart';
import '../state/app_state.dart';

import 'package:flutter/material.dart';
import '../widgets/progress_bar.dart';

class CountdownPage extends StatefulWidget {
  const CountdownPage({super.key});

  @override
  State<StatefulWidget> createState() => _CountdownPageState();
}

class _CountdownPageState extends State<CountdownPage> {
  static final releaseUtc = DateTime.utc(2025, 9, 17, 1, 0, 0);
  late final targetUtc = context.watch<AppState>().targetUtc;

  late final Timer _timer;
  DateTime _nowUtc = DateTime.now().toUtc();

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _nowUtc = DateTime.now().toUtc());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final remaining = targetUtc.difference(_nowUtc);
    final safeRemaining = remaining.isNegative ? Duration.zero : remaining;

    final totalSec = targetUtc
        .difference(releaseUtc)
        .inSeconds;
    final passedSec = _nowUtc
        .difference(releaseUtc)
        .inSeconds;

    final raw = totalSec <= 0 ? 1.0 : passedSec / totalSec;
    final progress = raw.clamp(0.0, 1.0);

    final days = safeRemaining.inDays;
    final hours = safeRemaining.inHours.remainder(24).toString().padLeft(
        2, '0');
    final mins = safeRemaining.inMinutes.remainder(60).toString().padLeft(
        2, '0');
    final secs = safeRemaining.inSeconds.remainder(60).toString().padLeft(
        2, '0');

    return Align(
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.only(top: 48), // подними/опусти как нравится
        child: Column(
          mainAxisSize: MainAxisSize.min,
          // важно, чтобы колонка не растягивалась на весь экран
          children: [
            Text(
              'If we are being precise...', // твой текст
              style: Theme
                  .of(context)
                  .textTheme
                  .titleLarge,
            ),
            const SizedBox(height: 12),

            Text('$days DAYS LEFT', style: Theme
                .of(context)
                .textTheme
                .displayMedium),
            const SizedBox(height: 8),

            Text('$hours:$mins:$secs', style: Theme
                .of(context)
                .textTheme
                .headlineMedium),
            const SizedBox(height: 20),

            Image.asset('lib/assets/goofy_bird.gif', width: 350, height: 350),
            const SizedBox(height: 20),

            ProgressWithMarker(progress: progress),

          ],
        ),
      ),
    );
  }
}