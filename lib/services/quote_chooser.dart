import 'dart:math';

class QuoteChooser {
  final List<String> quotes;
  final Random _random;
  
  QuoteChooser({
    required this.quotes, 
    Random? random,
  }) :_random = random ?? Random();
  
  String getRandomQuote() {
    if (quotes.isEmpty) return 'Bro where are the quotes?';
    return quotes[_random.nextInt(quotes.length)];
  }
}