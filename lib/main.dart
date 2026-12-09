
import 'package:material_ui/material_ui.dart';

import 'core/settings/zuno_settings.dart';
import 'core/settings/zuno_settings_storage.dart';
import 'core/theme/zuno_theme.dart';
import 'features/shell/presentation/zuno_shell_page.dart';

void main() {
  runApp(const ZunoApp());
}

class ZunoApp extends StatefulWidget {
  const ZunoApp({super.key});

  @override
  State<ZunoApp> createState() => _ZunoAppState();
}

class _ZunoAppState extends State<ZunoApp> {
  ZunoSettings _settings = const ZunoSettings();

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final savedSettings = await ZunoSettingsStorage.load();

      if (!mounted) {
        return;
      }

      final hasChanged =
          savedSettings.languageCode != _settings.languageCode ||
          savedSettings.themeName != _settings.themeName ||
          savedSettings.themeMode != _settings.themeMode ||
          savedSettings.companyName != _settings.companyName ||
          savedSettings.branchName != _settings.branchName ||
          savedSettings.baseCurrencyCode !=
              _settings.baseCurrencyCode ||
          savedSettings.isFirstLaunch != _settings.isFirstLaunch;

      if (hasChanged) {
        setState(() {
          _settings = savedSettings;
        });
      }
    } catch (_) {
      // Keep default settings if loading fails.
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZUNO',
      theme: ZunoTheme.build(
        theme: _settings.themeName,
        mode: _settings.themeMode,
      ),
      home: const ZunoShellPage(),
    );
  }
}
