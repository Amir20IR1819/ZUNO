
import 'package:shared_preferences/shared_preferences.dart';

import 'zuno_settings.dart';
import '../theme/zuno_colors.dart';

class ZunoSettingsStorage {
  ZunoSettingsStorage._();

  static const String _languageCodeKey = 'zuno.language_code';
  static const String _themeNameKey = 'zuno.theme_name';
  static const String _themeModeKey = 'zuno.theme_mode';
  static const String _companyNameKey = 'zuno.company_name';
  static const String _branchNameKey = 'zuno.branch_name';
  static const String _baseCurrencyCodeKey =
      'zuno.base_currency_code';
  static const String _isFirstLaunchKey = 'zuno.is_first_launch';

  static Future<ZunoSettings> load() async {
    final preferences = await SharedPreferences.getInstance();

    return ZunoSettings(
      languageCode: preferences.getString(_languageCodeKey) ?? 'en',
      themeName: _readThemeName(
        preferences.getString(_themeNameKey),
      ),
      themeMode: _readThemeMode(
        preferences.getString(_themeModeKey),
      ),
      companyName: preferences.getString(_companyNameKey) ?? '',
      branchName: preferences.getString(_branchNameKey) ?? '',
      baseCurrencyCode:
          preferences.getString(_baseCurrencyCodeKey) ?? 'EUR',
      isFirstLaunch:
          preferences.getBool(_isFirstLaunchKey) ?? true,
    );
  }

  static Future<bool> save(ZunoSettings settings) async {
    final preferences = await SharedPreferences.getInstance();

    final results = await Future.wait<bool>([
      preferences.setString(
        _languageCodeKey,
        settings.languageCode,
      ),
      preferences.setString(
        _themeNameKey,
        settings.themeName.name,
      ),
      preferences.setString(
        _themeModeKey,
        settings.themeMode.name,
      ),
      preferences.setString(
        _companyNameKey,
        settings.companyName,
      ),
      preferences.setString(
        _branchNameKey,
        settings.branchName,
      ),
      preferences.setString(
        _baseCurrencyCodeKey,
        settings.baseCurrencyCode,
      ),
      preferences.setBool(
        _isFirstLaunchKey,
        settings.isFirstLaunch,
      ),
    ]);

    return results.every((result) => result);
  }

  static Future<bool> clear() async {
    final preferences = await SharedPreferences.getInstance();

    return preferences.clear();
  }

  static ZunoThemeName _readThemeName(String? value) {
    for (final theme in ZunoThemeName.values) {
      if (theme.name == value) {
        return theme;
      }
    }

    return ZunoThemeName.champagne;
  }

  static ZunoThemeMode _readThemeMode(String? value) {
    for (final mode in ZunoThemeMode.values) {
      if (mode.name == value) {
        return mode;
      }
    }

    return ZunoThemeMode.dark;
  }
}
