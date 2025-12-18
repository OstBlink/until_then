import 'package:flutter/material.dart';

class QuoteBar extends StatelessWidget {
  final String quote;

  const QuoteBar({super.key, required this.quote});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = scheme.surfaceContainerLowest;

    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 64,
        child:
          Container(
            alignment: Alignment.center,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: bg,
            child: Text(
              quote,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
      )
    );
  }
}