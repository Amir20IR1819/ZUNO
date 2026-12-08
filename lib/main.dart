
import 'package:material_ui/material_ui.dart';

import 'core/theme/zuno_colors.dart';
import 'core/theme/zuno_theme.dart';
import 'features/dashboard/presentation/zuno_dashboard_page.dart';

void main() {
  runApp(const ZunoApp());
}

class ZunoApp extends StatelessWidget {
  const ZunoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ZUNO',

      theme: ZunoTheme.build(
        theme: ZunoThemeName.champagne,
        mode: ZunoThemeMode.dark,
      ),

      home: const ZunoDashboardPage(),
    );
  }
}
