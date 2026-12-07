
import 'package:material_ui/material_ui.dart';

import 'zuno_colors.dart';

class ZunoTheme {
  ZunoTheme._();

  static ThemeData build({
    required ZunoThemeName theme,
    required ZunoThemeMode mode,
  }) {
    final palette = ZunoColors.getPalette(
      theme: theme,
      mode: mode,
    );

    final brightness = mode == ZunoThemeMode.dark
        ? Brightness.dark
        : Brightness.light;

    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: Color(palette.primary),
      onPrimary: mode == ZunoThemeMode.dark
          ? const Color(0xFF101010)
          : const Color(0xFFFFFFFF),
      secondary: Color(palette.secondary),
      onSecondary: const Color(0xFFFFFFFF),
      error: Color(palette.error),
      onError: const Color(0xFFFFFFFF),
      surface: Color(palette.surface),
      onSurface: Color(palette.textPrimary),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: Color(palette.background),
      fontFamily: 'Arial',

      appBarTheme: AppBarTheme(
        backgroundColor: Color(palette.background),
        foregroundColor: Color(palette.textPrimary),
        elevation: 0,
        centerTitle: false,
        surfaceTintColor: Colors.transparent,
      ),

      cardTheme: CardThemeData(
        color: Color(palette.surface),
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: Color(palette.border),
            width: 1,
          ),
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(palette.primary),
          foregroundColor: mode == ZunoThemeMode.dark
              ? const Color(0xFF101010)
              : const Color(0xFFFFFFFF),
          elevation: 0,
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: Color(palette.primary),
          side: BorderSide(
            color: Color(palette.border),
          ),
          minimumSize: const Size(48, 48),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Color(palette.surface),
        hintStyle: TextStyle(
          color: Color(palette.textSecondary),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Color(palette.border),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Color(palette.border),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: Color(palette.primary),
            width: 1.5,
          ),
        ),
      ),

      dividerTheme: DividerThemeData(
        color: Color(palette.border),
        thickness: 1,
        space: 1,
      ),

      iconTheme: IconThemeData(
        color: Color(palette.textSecondary),
        size: 22,
      ),

      textTheme: TextTheme(
        bodyLarge: TextStyle(
          color: Color(palette.textPrimary),
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: Color(palette.textPrimary),
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: Color(palette.textSecondary),
          fontSize: 12,
        ),
        titleLarge: TextStyle(
          color: Color(palette.textPrimary),
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
        titleMedium: TextStyle(
          color: Color(palette.textPrimary),
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
        titleSmall: TextStyle(
          color: Color(palette.textPrimary),
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
