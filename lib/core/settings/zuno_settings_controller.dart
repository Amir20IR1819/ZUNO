
import 'package:flutter/foundation.dart';

import 'zuno_settings.dart';
import 'zuno_settings_storage.dart';
import '../theme/zuno_colors.dart';

class ZunoSettingsController extends ChangeNotifier {
  ZunoSettingsController({
    ZunoSettings initialSettings = const ZunoSettings(),
  }) : _settings = initialSettings;

  ZunoSettings _settings;

  ZunoSettings get settings => _settings;

  bool _isSaving = false;

  bool get isSaving => _isSaving;

  Future<bool> update({
    String? languageCode,
    ZunoThemeName? themeName,
    ZunoThemeMode? themeMode,
    String? companyName,
    String? branchName,
    String? baseCurrencyCode,
    bool? isFirstLaunch,
  }) async {
    final updatedSettings = _settings.copyWith(
      languageCode: languageCode,
      themeName: themeName,
      themeMode: themeMode,
      companyName: companyName,
      branchName: branchName,
      baseCurrencyCode: baseCurrencyCode,
      isFirstLaunch: isFirstLaunch,
    );

    _settings = updatedSettings;
    _isSaving = true;
    notifyListeners();

    try {
      final success = await ZunoSettingsStorage.save(
        updatedSettings,
      );

      return success;
    } catch (_) {
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  Future<void> reload() async {
    _settings = await ZunoSettingsStorage.load();
    notifyListeners();
  }
}
