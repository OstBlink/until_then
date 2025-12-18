class FontPreset {
  final String name;
  final String? family; // null = системный
  const FontPreset(this.name, this.family);
}

const fontPresets = <FontPreset>[
  FontPreset('Standard', 'Dot Matrix'),
  FontPreset('JetBrains Mono', 'JetBrainsMono'),
  FontPreset('Fira Code', 'FiraCode'),
  FontPreset('ComicShanns Mono', 'ComicShannsMono'),
  FontPreset('Agave', 'Agave'),
  FontPreset('ThreeTwentySevenZero', 'ThreeTwentySevenZero')
];