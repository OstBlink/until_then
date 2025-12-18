import 'package:flutter/material.dart';

class TitleBar extends StatelessWidget {
  final String title;
  final bool alignSide;

  const TitleBar({super.key, required this.title, required this.alignSide});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = scheme.surfaceContainerLowest;

    return SafeArea(
      bottom: false,
      child: SizedBox(
        height: 64,
        child: Container(
          alignment: alignSide ? Alignment.centerLeft : Alignment.centerRight,
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          color: bg,
          child: Text(
            title,
            textAlign: alignSide ? TextAlign.left : TextAlign.right,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 30),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}