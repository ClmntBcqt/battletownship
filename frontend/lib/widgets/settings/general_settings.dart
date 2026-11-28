import 'package:battlemap/services/settings_service.dart';
import 'package:battlemap/widgets/settings/setting_section_title.dart';
import 'package:battlemap/widgets/settings/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GeneralSettings extends StatefulWidget {
  const new({super.key});

  @override
  State<GeneralSettings> createState() => _GeneralSettingsState();
}

class _GeneralSettingsState extends State<GeneralSettings> {
  @override
  Widget build(BuildContext context) {
    SettingsService settingsService = context.watch<SettingsService>();
    return SettingSection(
      title: "Général",
      children: [
        SettingTile(
          child: SegmentedButton(
            selectedIcon: getIcon(settingsService.darkModeSetting),
            segments: [ThemeMode.dark, ThemeMode.system, ThemeMode.light]
                .map(
                  (v) => ButtonSegment(
                    value: v,
                    icon: getIcon(v),
                    label: Text(getLabel(v)),
                  ),
                )
                .toList(),
            selected: {settingsService.darkModeSetting},
            onSelectionChanged: (value) => setState(() {
              settingsService.darkModeSetting = value.first;
            }),
          ),
        ),
      ],
    );
  }

  String getLabel(ThemeMode themeMode) => switch (themeMode) {
    .dark => "sombre",
    .light => "clair",
    .system => "système",
  };

  Widget? getIcon(ThemeMode themeMode) => switch (themeMode) {
    .dark => Icon(Icons.dark_mode),
    .light => Icon(Icons.light_mode),
    .system => Icon(Icons.app_settings_alt),
  };
}
