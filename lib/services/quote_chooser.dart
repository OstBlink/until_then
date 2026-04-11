import 'dart:math';

class QuoteChooser {
  final List<String> quotes;
  final Random _random;
  String? _lastQuote; // Для хранения последней выбранной цитаты

  QuoteChooser({
    required this.quotes,
    Random? random,
  }) : _random = random ?? Random();

  String getRandomQuote() {
    if (quotes.isEmpty) return 'Bro where are the quotes?';

    String newQuote;
    do {
      newQuote = quotes[_random.nextInt(quotes.length)];
    } while (newQuote == _lastQuote); // Проверка, что цитата не повторяется

    _lastQuote = newQuote; // Обновляем последнюю цитату
    return newQuote;
  }
}