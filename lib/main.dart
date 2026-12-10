
import 'package:material_ui/material_ui.dart';
import 'package:cupertino_ui/cupertino_ui.dart' as cupertino_ui;
import 'package:flutter_localizations/flutter_localizations.dart'
    as flutter_localizations;

import 'core/settings/zuno_settings_controller.dart';
import 'core/theme/zuno_theme.dart';
import 'features/shell/presentation/zuno_shell_page.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(const ZunoApp());
}

class ZunoApp extends StatefulWidget {
  const ZunoApp({super.key});

  @override
  State<ZunoApp> createState() => _ZunoAppState();
}

class _ZunoAppState extends State<ZunoApp> {
  late final ZunoSettingsController _settingsController;

  @override
  void initState() {
    super.initState();

    _settingsController = ZunoSettingsController();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      await _settingsController.reload();
    } catch (_) {
      // Keep default settings if loading fails.
    }
  }

  @override
  void dispose() {
    _settingsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _settingsController,
      builder: (context, child) {
        final settings = _settingsController.settings;

        const supportedLocales = AppLocalizations.supportedLocales;

        final isSupportedLanguage = supportedLocales.any(
          (locale) => locale.languageCode == settings.languageCode,
        );

        final selectedLocale = isSupportedLanguage
            ? Locale(settings.languageCode)
            : const Locale('en');

        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'ZUNO',
          locale: selectedLocale,
          supportedLocales: supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            cupertino_ui.GlobalCupertinoLocalizations.delegate,
            flutter_localizations.GlobalWidgetsLocalizations.delegate,
          ],
          theme: ZunoTheme.build(
            theme: settings.themeName,
            mode: settings.themeMode,
          ),
          home: ZunoShellPage(
            settingsController: _settingsController,
          ),
        );
      },
    );
  }
}
