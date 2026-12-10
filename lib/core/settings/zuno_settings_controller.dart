
import 'dart:async';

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

  int _pendingSaves = 0;

  bool get isSaving => _pendingSaves > 0;

  Future<void> _saveQueue = Future<void>.value();

  int _revision = 0;

  bool _disposed = false;

  void _notifySafely() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  Future<bool> update({
    String? languageCode,
    ZunoThemeName? themeName,
    ZunoThemeMode? themeMode,
    String? companyName,
    String? branchName,
    String? baseCurrencyCode,
    bool? isFirstLaunch,
  }) {
    if (_disposed) {
      return Future<bool>.value(false);
    }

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
    _revision++;

    _pendingSaves++;
    _notifySafely();

    final completer = Completer<bool>();

    _saveQueue = _saveQueue.then((_) async {
      var success = false;

      try {
        success = await ZunoSettingsStorage.save(
          updatedSettings,
        );
      } catch (_) {
        success = false;
      }

      if (!completer.isCompleted) {
        completer.complete(success);
      }

      _pendingSaves--;
      _notifySafely();
    });

    return completer.future;
  }

  Future<void> reload() async {
    if (_disposed) {
      return;
    }

    final revisionAtStart = _revision;
    final pendingSaves = _saveQueue;

    await pendingSaves;

    if (_disposed) {
      return;
    }

    final loadedSettings = await ZunoSettingsStorage.load();

    if (_disposed) {
      return;
    }

    // Do not overwrite settings changed while loading was in progress.
    if (_revision != revisionAtStart) {
      return;
    }

    _settings = loadedSettings;
    _notifySafely();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
