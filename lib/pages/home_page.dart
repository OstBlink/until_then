import 'package:flutter/material.dart';
import '../pages/countdown_page.dart';
import '../pages/settings_page.dart';
import '../pages/calendar_page.dart';

import '../services/quote_chooser.dart';

import '../utils/quotes.dart';

import '../widgets/quotebar.dart';
import '../widgets/titlebar.dart';
import '../widgets/navigation_bar.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final String quote;
  late final PageController _controller;
  var selectedIndex = 1;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: selectedIndex);
    quote = QuoteChooser(quotes: quotes).getRandomQuote();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var colorScheme = Theme.of(context).colorScheme;

    Widget topBar;

    switch (selectedIndex) {
      case 0:
        topBar = const TitleBar(key: ValueKey('settings'), title: 'Settings',alignSide: true);
        break;
      case 1:
        topBar = QuoteBar(key: ValueKey('home'), quote: quote);
        break;
      case 2:
        topBar = const TitleBar(key: ValueKey('calendar'), title: 'Calendar',alignSide: false);
        break;
      default:
        topBar = const SizedBox.shrink();
        throw UnimplementedError('no widget for $selectedIndex');
    }

    return Scaffold(
      body: Column(
        children: [
          SizedBox(
            child: ColoredBox(
              color: colorScheme.surfaceContainerLowest,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 220),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: topBar,
              ),
            ),
          ),
          Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: (i) => setState(() => selectedIndex = i),
              children: const [
                SettingsPage(), // SettingsPage позже
                CountdownPage(), // Main countdown page позже
                CalendarPage(), // CalendarPage позже
              ],
              ),

          ),
        ],
      ),
      bottomNavigationBar: CNavigationBar(
        selectedIndex: selectedIndex,
        onTap: (i) {
          setState(() => selectedIndex = i);
          _controller.animateToPage(i, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
        },
      ),
    );
  }
}