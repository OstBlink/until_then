import 'package:flutter/material.dart';
import '../services/quote_chooser.dart';
import '../utils/quotes.dart';

class QuoteBar extends StatefulWidget {
  const QuoteBar({super.key});

  @override
  _QuoteBarState createState() => _QuoteBarState();
}

class _QuoteBarState extends State<QuoteBar> with SingleTickerProviderStateMixin {
  late String quote;
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Инициализация с случайной цитатой
    quote = QuoteChooser(quotes: quotes).getRandomQuote();

    // Создаём AnimationController для управления анимацией
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Создаём анимацию для прыжка (масштабирование)
    _scaleAnimation = Tween(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.elasticOut),
    );

    // Запускаем анимацию при старте
    _controller.forward(from: 0.0);  // Запускаем анимацию с начала
  }

  // Функция для смены цитаты при нажатии
  void changeQuote() {
    setState(() {
      quote = QuoteChooser(quotes: quotes).getRandomQuote();
    });

    // Запускаем анимацию при смене цитаты
    _controller.forward(from: 0.0); // Запускаем анимацию с начала
  }

  @override
  void dispose() {
    _controller.dispose(); // Не забываем освободить ресурсы
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final bg = scheme.surfaceContainerLowest;

    return GestureDetector(
      onTap: changeQuote,  // Изменяем цитату при нажатии
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: 64,
          child: Container(
            alignment: Alignment.center,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: bg,
            child: AnimatedBuilder(
              animation: _scaleAnimation,
              builder: (context, child) {
                return Transform.scale(
                  scale: _scaleAnimation.value, // Применяем анимацию масштаба
                  child: child,
                );
              },
              child: Text(
                quote,
                key: ValueKey<String>(quote), // Это гарантирует перерисовку
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 18),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
