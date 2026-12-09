
import '../theme/zuno_colors.dart';

class ZunoSettings {
  const ZunoSettings({
    this.languageCode = 'en',
    this.themeName = ZunoThemeName.champagne,
    this.themeMode = ZunoThemeMode.dark,
    this.companyName = '',
    this.branchName = '',
    this.baseCurrencyCode = 'EUR',
    this.isFirstLaunch = true,
  });

  final String languageCode;
  final ZunoThemeName themeName;
  final ZunoThemeMode themeMode;

  final String companyName;
  final String branchName;

  final String baseCurrencyCode;
  final bool isFirstLaunch;

  ZunoSettings copyWith({
    String? languageCode,
    ZunoThemeName? themeName,
    ZunoThemeMode? themeMode,
    String? companyName,
    String? branchName,
    String? baseCurrencyCode,
    bool? isFirstLaunch,
  }) {
    return ZunoSettings(
      languageCode: languageCode ?? this.languageCode,
      themeName: themeName ?? this.themeName,
      themeMode: themeMode ?? this.themeMode,
      companyName: companyName ?? this.companyName,
      branchName: branchName ?? this.branchName,
      baseCurrencyCode: baseCurrencyCode ?? this.baseCurrencyCode,
      isFirstLaunch: isFirstLaunch ?? this.isFirstLaunch,
    );
  }
}
