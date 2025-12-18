import 'package:flutter/material.dart';

class ThemePreset {
  final String name;
  final Color seed;
  const ThemePreset(this.name, this.seed);
}

const presets = <ThemePreset>[
  ThemePreset('Indigo', Color(0xFF0015FF)),
  ThemePreset('Gorgeous Violet', Color(0xFF7300FF)),
  ThemePreset('Soft Blue', Color(0xFF00EAFF)),
  ThemePreset('Vicious Orange', Color(0xFFFF6A00)),
  ThemePreset('Noir', Color(0xFF020407)),
  ThemePreset('Punchy Green', Color(0xFF279A0A))
];