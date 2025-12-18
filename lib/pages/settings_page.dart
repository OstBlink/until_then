import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../state/app_state.dart';
import '../utils/themes.dart';
import '../utils/fonts.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        tileCard(
          context,
          ListTile(
            title: const Text('Theme'),
            subtitle: Text(appState.preset.name),
            trailing: DropdownButtonHideUnderline(
              child: DropdownButton<ThemePreset>(
                value: appState.preset,
                items: [
                  for (final p in presets)
                    DropdownMenuItem(
                      value: p,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(radius: 6, backgroundColor: p.seed),
                          const SizedBox(width: 8),
                          Text(p.name),
                        ],
                      ),
                    ),
                ],
                onChanged: (p) {
                  if (p != null) context.read<AppState>().setPreset(p);
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        tileCard(
          context,
          ListTile(
            title: const Text('Font'),
            subtitle: Text(appState.font.name),
            trailing: DropdownButtonHideUnderline(
              child: DropdownButton<FontPreset>(
                value: appState.font,
                items: [
                  for (final f in fontPresets)
                    DropdownMenuItem(
                      value: f,
                      child: Text(f.name),
                    ),
                ],
                onChanged: (f) {
                  if (f != null) context.read<AppState>().setFont(f);
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 10),
        tileCard(
          context,
          ListTile(
            title: const Text('Target time'),
            subtitle: Text(_fmtUtc(appState.targetUtc)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _pickTargetUtc(context),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}

Widget tileCard(BuildContext context, Widget child) {
  final scheme = Theme.of(context).colorScheme;
  return Material(
    color: scheme.surfaceContainerLow, // фон пункта
    borderRadius: BorderRadius.circular(12),
    child: child,
  );
}

Future<void> _pickTargetUtc(BuildContext context) async {
  final appState = context.read<AppState>();
  final current = appState.targetUtc;

  final date = await showDatePicker(
    context: context,
    initialDate: DateTime(current.year, current.month, current.day),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );
  if (date == null) return;

  final time = await showTimePicker(
    context: context,
    initialTime: TimeOfDay(hour: current.hour, minute: current.minute),
  );
  if (time == null) return;

  final newTargetUtc = DateTime.utc(
    date.year,
    date.month,
    date.day,
    time.hour,
    time.minute,
    0,
  );

  appState.setTargetUtc(newTargetUtc);
}

String _fmtUtc(DateTime dt) {
  String two(int n) => n.toString().padLeft(2, '0');
  return '${dt.year}-${two(dt.month)}-${two(dt.day)}  ${two(dt.hour)}:${two(dt.minute)} UTC';
}
