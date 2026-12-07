
enum ZunoThemeName {
  ocean,
  titanium,
  champagne,
  aurora,
  ruby,
  arctic,
}

enum ZunoThemeMode {
  light,
  dark,
}

class ZunoPalette {
  final int background;
  final int surface;
  final int elevatedSurface;
  final int primary;
  final int secondary;
  final int accent;
  final int textPrimary;
  final int textSecondary;
  final int border;
  final int success;
  final int warning;
  final int error;
  final int info;

  const ZunoPalette({
    required this.background,
    required this.surface,
    required this.elevatedSurface,
    required this.primary,
    required this.secondary,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.warning,
    required this.error,
    required this.info,
  });
}

class ZunoColors {
  ZunoColors._();

  // OCEAN

  static const oceanDark = ZunoPalette(
    background: 0xFF101B24,
    surface: 0xFF182936,
    elevatedSurface: 0xFF223746,
    primary: 0xFF16B8A6,
    secondary: 0xFF397E91,
    accent: 0xFF69D8CC,
    textPrimary: 0xFFF1F7F8,
    textSecondary: 0xFFA8BBC4,
    border: 0xFF304653,
    success: 0xFF36B37E,
    warning: 0xFFFFB547,
    error: 0xFFE45D65,
    info: 0xFF55A9E8,
  );

  static const oceanLight = ZunoPalette(
    background: 0xFFF2F7F8,
    surface: 0xFFFFFFFF,
    elevatedSurface: 0xFFE5F0F2,
    primary: 0xFF087F78,
    secondary: 0xFF397E91,
    accent: 0xFF16A99D,
    textPrimary: 0xFF172A32,
    textSecondary: 0xFF607780,
    border: 0xFFD4E1E5,
    success: 0xFF21865D,
    warning: 0xFFB87916,
    error: 0xFFC63E49,
    info: 0xFF287BB8,
  );

  // TITANIUM

  static const titaniumDark = ZunoPalette(
    background: 0xFF191A1E,
    surface: 0xFF24262C,
    elevatedSurface: 0xFF30333B,
    primary: 0xFFA7A9B5,
    secondary: 0xFF85899B,
    accent: 0xFFB9A5E8,
    textPrimary: 0xFFF3F2F7,
    textSecondary: 0xFFB2B1BD,
    border: 0xFF41434D,
    success: 0xFF55B98A,
    warning: 0xFFE9B65E,
    error: 0xFFE36B73,
    info: 0xFF83B9E8,
  );

  static const titaniumLight = ZunoPalette(
    background: 0xFFF3F3F6,
    surface: 0xFFFFFFFF,
    elevatedSurface: 0xFFE7E8ED,
    primary: 0xFF686C7B,
    secondary: 0xFF85899B,
    accent: 0xFF9277C8,
    textPrimary: 0xFF22232B,
    textSecondary: 0xFF686A78,
    border: 0xFFD9DAE1,
    success: 0xFF25845C,
    warning: 0xFFAD741B,
    error: 0xFFC13D4B,
    info: 0xFF397BB5,
  );

  // CHAMPAGNE

  static const champagneDark = ZunoPalette(
    background: 0xFF171B19,
    surface: 0xFF222925,
    elevatedSurface: 0xFF303A33,
    primary: 0xFFC5A45E,
    secondary: 0xFF788B78,
    accent: 0xFFE2C88F,
    textPrimary: 0xFFF5F1E8,
    textSecondary: 0xFFB9B7AA,
    border: 0xFF414A40,
    success: 0xFF63B58A,
    warning: 0xFFE5B65C,
    error: 0xFFE16B68,
    info: 0xFF83B9C9,
  );

  static const champagneLight = ZunoPalette(
    background: 0xFFF7F5EF,
    surface: 0xFFFFFFFF,
    elevatedSurface: 0xFFECE9DD,
    primary: 0xFF9A793B,
    secondary: 0xFF71836F,
    accent: 0xFFC5A45E,
    textPrimary: 0xFF292C26,
    textSecondary: 0xFF77776C,
    border: 0xFFDEDACB,
    success: 0xFF32835B,
    warning: 0xFFAC771C,
    error: 0xFFC34745,
    info: 0xFF397E98,
  );

  // AURORA

  static const auroraDark = ZunoPalette(
    background: 0xFF111827,
    surface: 0xFF1B2738,
    elevatedSurface: 0xFF27364A,
    primary: 0xFF39C69A,
    secondary: 0xFF528BCB,
    accent: 0xFF8A83E8,
    textPrimary: 0xFFF1F5FC,
    textSecondary: 0xFFAAB8CC,
    border: 0xFF34445A,
    success: 0xFF42BD87,
    warning: 0xFFFFB84D,
    error: 0xFFE76578,
    info: 0xFF61A9EC,
  );

  static const auroraLight = ZunoPalette(
    background: 0xFFF2F5FA,
    surface: 0xFFFFFFFF,
    elevatedSurface: 0xFFE5EBF5,
    primary: 0xFF168B68,
    secondary: 0xFF477CB8,
    accent: 0xFF7469C8,
    textPrimary: 0xFF202B3A,
    textSecondary: 0xFF66758B,
    border: 0xFFD8E0EC,
    success: 0xFF25865D,
    warning: 0xFFAC751B,
    error: 0xFFC53F55,
    info: 0xFF397DBD,
  );

  // RUBY

  static const rubyDark = ZunoPalette(
    background: 0xFF21171C,
    surface: 0xFF302128,
    elevatedSurface: 0xFF402C35,
    primary: 0xFFC94F68,
    secondary: 0xFF92506A,
    accent: 0xFFE99AAA,
    textPrimary: 0xFFFFF1F3,
    textSecondary: 0xFFCBB3BA,
    border: 0xFF563B46,
    success: 0xFF61B58B,
    warning: 0xFFE9B45C,
    error: 0xFFE75C65,
    info: 0xFF82B7DC,
  );

  static const rubyLight = ZunoPalette(
    background: 0xFFFAF2F4,
    surface: 0xFFFFFFFF,
    elevatedSurface: 0xFFF2E4E9,
    primary: 0xFFAA3452,
    secondary: 0xFF92506A,
    accent: 0xFFD96D86,
    textPrimary: 0xFF33232A,
    textSecondary: 0xFF806A73,
    border: 0xFFE8D5DC,
    success: 0xFF32835C,
    warning: 0xFFAC741A,
    error: 0xFFC12F45,
    info: 0xFF397CA9,
  );

  // ARCTIC

  static const arcticDark = ZunoPalette(
    background: 0xFF14212D,
    surface: 0xFF1D2D3B,
    elevatedSurface: 0xFF293C4D,
    primary: 0xFF75BCEB,
    secondary: 0xFF6D94B3,
    accent: 0xFFB0E1F5,
    textPrimary: 0xFFF1F8FC,
    textSecondary: 0xFFB0C4D2,
    border: 0xFF354C5E,
    success: 0xFF55B68B,
    warning: 0xFFE8B65D,
    error: 0xFFE36A72,
    info: 0xFF6BB9EB,
  );

  static const arcticLight = ZunoPalette(
    background: 0xFFF1F6FA,
    surface: 0xFFFFFFFF,
    elevatedSurface: 0xFFE3EDF4,
    primary: 0xFF347FAE,
    secondary: 0xFF668DAA,
    accent: 0xFF65A9D3,
    textPrimary: 0xFF1E303E,
    textSecondary: 0xFF657D8E,
    border: 0xFFD4E1EA,
    success: 0xFF29835D,
    warning: 0xFFAC741B,
    error: 0xFFC23F49,
    info: 0xFF327EB7,
  );

  // SELECT A PALETTE

  static ZunoPalette getPalette({
    required ZunoThemeName theme,
    required ZunoThemeMode mode,
  }) {
    switch (theme) {
      case ZunoThemeName.ocean:
        return mode == ZunoThemeMode.dark ? oceanDark : oceanLight;

      case ZunoThemeName.titanium:
        return mode == ZunoThemeMode.dark
            ? titaniumDark
            : titaniumLight;

      case ZunoThemeName.champagne:
        return mode == ZunoThemeMode.dark
            ? champagneDark
            : champagneLight;

      case ZunoThemeName.aurora:
        return mode == ZunoThemeMode.dark ? auroraDark : auroraLight;

      case ZunoThemeName.ruby:
        return mode == ZunoThemeMode.dark ? rubyDark : rubyLight;

      case ZunoThemeName.arctic:
        return mode == ZunoThemeMode.dark ? arcticDark : arcticLight;
    }
  }
}
