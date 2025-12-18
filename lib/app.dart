import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/home_page.dart';
import 'state/app_state.dart';

class MyApp extends StatelessWidget {
  final AppState appState;
  const MyApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: appState,
      child: Builder(
        builder: (context) {
          final s = context.watch<AppState>();
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: s.theme,
            themeMode: ThemeMode.dark,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}