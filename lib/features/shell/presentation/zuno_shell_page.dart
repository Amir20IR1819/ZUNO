
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform;
import 'package:material_ui/material_ui.dart';

import '../../../core/settings/zuno_settings.dart';
import '../../../core/settings/zuno_settings_controller.dart';
import '../../../core/theme/zuno_colors.dart';
import '../../../l10n/app_localizations.dart';
import '../../dashboard/presentation/zuno_dashboard_page.dart';

class ZunoShellPage extends StatefulWidget {
  const ZunoShellPage({
    super.key,
    required this.settingsController,
  });

  final ZunoSettingsController settingsController;

  @override
  State<ZunoShellPage> createState() => _ZunoShellPageState();
}

class _ZunoShellPageState extends State<ZunoShellPage> {
  int _selectedIndex = 0;

  static const List<IconData> _moduleIcons = [
    Icons.dashboard_outlined,
    Icons.point_of_sale_outlined,
    Icons.warehouse_outlined,
    Icons.groups_outlined,
    Icons.shopping_cart_outlined,
    Icons.account_balance_outlined,
    Icons.route_outlined,
    Icons.analytics_outlined,
    Icons.auto_awesome_outlined,
  ];

  static const int _settingsIndex = 9;

  List<String> _moduleNames(AppLocalizations l10n) {
    return [
      l10n.dashboard,
      l10n.sales,
      l10n.inventory,
      l10n.customers,
      l10n.purchases,
      l10n.accounting,
      l10n.visitors,
      l10n.reports,
      l10n.aiAssistant,
    ];
  }

  void _selectModule(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _buildSelectedPage() {
    if (_selectedIndex == 0) {
      return const ZunoDashboardPage();
    }

    if (_selectedIndex == _settingsIndex) {
      return _SettingsPage(
        controller: widget.settingsController,
      );
    }

    final l10n = AppLocalizations.of(context)!;
    final moduleNames = _moduleNames(l10n);

    return _ModulePlaceholderPage(
      title: moduleNames[_selectedIndex],
      icon: _moduleIcons[_selectedIndex],
    );
  }

  Widget _buildBrandHeader() {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
      child: Row(
        children: [
          Container(
            width: 46,
            height: 46,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.13),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: colors.primary.withValues(alpha: 0.55),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              'Z',
              style: TextStyle(
                color: colors.primary,
                fontSize: 30,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.appName,
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
              Text(
                l10n.appSlogan,
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                  fontSize: 9,
                  letterSpacing: 0.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompanyCard() {
    final colors = Theme.of(context).colorScheme;
    final settings = widget.settingsController.settings;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              Icons.business_outlined,
              color: colors.primary,
              size: 21,
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  settings.companyName.isEmpty
                      ? l10n.companyName
                      : settings.companyName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  settings.branchName.isEmpty
                      ? l10n.branchName
                      : settings.branchName,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.keyboard_arrow_down,
            color: colors.onSurfaceVariant,
            size: 20,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 22, 16, 9),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontSize: 10,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.4,
        ),
      ),
    );
  }

  Widget _buildNavigationItem({
    required int index,
    required String title,
    required IconData icon,
  }) {
    final colors = Theme.of(context).colorScheme;
    final selected = _selectedIndex == index;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 3,
      ),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        decoration: BoxDecoration(
          color: selected
              ? colors.primary.withValues(alpha: 0.13)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(11),
          border: Border.all(
            color: selected
                ? colors.primary.withValues(alpha: 0.35)
                : Colors.transparent,
          ),
        ),
        child: InkWell(
          borderRadius: BorderRadius.circular(11),
          onTap: () => _selectModule(index),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 12,
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: selected
                      ? colors.primary
                      : colors.onSurfaceVariant,
                ),
                const SizedBox(width: 13),
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      color: selected
                          ? colors.primary
                          : colors.onSurface,
                      fontSize: 13,
                      fontWeight:
                          selected ? FontWeight.w700 : FontWeight.w500,
                    ),
                  ),
                ),
                if (selected)
                  Container(
                    width: 5,
                    height: 20,
                    decoration: BoxDecoration(
                      color: colors.primary,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDesktopSidebar() {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final moduleNames = _moduleNames(l10n);

    return Container(
      width: 265,
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          right: BorderSide(
            color: colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: Column(
        children: [
          _buildBrandHeader(),
          _buildCompanyCard(),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionLabel(l10n.workspace),
                  _buildNavigationItem(
                    index: 0,
                    title: moduleNames[0],
                    icon: _moduleIcons[0],
                  ),
                  _buildSectionLabel(l10n.businessOperations),
                  for (int i = 1; i <= 6; i++)
                    _buildNavigationItem(
                      index: i,
                      title: moduleNames[i],
                      icon: _moduleIcons[i],
                    ),
                  _buildSectionLabel(l10n.intelligence),
                  for (int i = 7; i <= 8; i++)
                    _buildNavigationItem(
                      index: i,
                      title: moduleNames[i],
                      icon: _moduleIcons[i],
                    ),
                ],
              ),
            ),
          ),
          const Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: _buildNavigationItem(
              index: _settingsIndex,
              title: l10n.settings,
              icon: Icons.settings_outlined,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Text(
              '${l10n.appName}  •  ${l10n.version} 1.0.0',
              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontSize: 10,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _showMoreModules() async {
    final l10n = AppLocalizations.of(context)!;
    final moduleNames = _moduleNames(l10n);

    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        final sheetL10n = AppLocalizations.of(sheetContext)!;

        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Text(
                  sheetL10n.zunoModules,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              for (int i = 3; i < moduleNames.length; i++)
                ListTile(
                  leading: Icon(_moduleIcons[i]),
                  title: Text(moduleNames[i]),
                  selected: _selectedIndex == i,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _selectModule(i);
                  },
                ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: Text(sheetL10n.settings),
                selected: _selectedIndex == _settingsIndex,
                onTap: () {
                  Navigator.pop(sheetContext);
                  _selectModule(_settingsIndex);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;

    // Determine the platform from Flutter's actual target platform,
    // not from ThemeData, which can be overridden by the active theme.
    final isAndroid =
        defaultTargetPlatform == TargetPlatform.android;

    // Android always uses bottom navigation.
    // Wide desktop layouts are reserved for non-Android platforms.
    final isWide = !isAndroid && screenWidth >= 900;

    final l10n = AppLocalizations.of(context)!;

    if (isWide) {
      return Scaffold(
        body: Row(
          children: [
            _buildDesktopSidebar(),
            Expanded(
              child: _buildSelectedPage(),
            ),
          ],
        ),
      );
    }

    final bottomSelectedIndex =
        _selectedIndex <= 2 ? _selectedIndex : 3;

    return Scaffold(
      body: _buildSelectedPage(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: bottomSelectedIndex,
        onDestinationSelected: (index) {
          if (index == 3) {
            _showMoreModules();
          } else {
            _selectModule(index);
          }
        },
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.dashboard_outlined),
            selectedIcon: const Icon(Icons.dashboard),
            label: l10n.dashboard,
          ),
          NavigationDestination(
            icon: const Icon(Icons.point_of_sale_outlined),
            selectedIcon: const Icon(Icons.point_of_sale),
            label: l10n.sales,
          ),
          NavigationDestination(
            icon: const Icon(Icons.warehouse_outlined),
            selectedIcon: const Icon(Icons.warehouse),
            label: l10n.inventory,
          ),
          NavigationDestination(
            icon: const Icon(Icons.apps_outlined),
            selectedIcon: const Icon(Icons.apps),
            label: l10n.more,
          ),
        ],
      ),
    );
  }
}

class _SettingsPage extends StatefulWidget {
  const _SettingsPage({
    required this.controller,
  });

  final ZunoSettingsController controller;

  @override
  State<_SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<_SettingsPage> {
  late final TextEditingController _companyNameController;
  late final TextEditingController _branchNameController;

  late String _selectedCurrencyCode;

  bool _hasSaved = false;

  static const List<String> _supportedCurrencies = [
    'EUR',
    'USD',
    'GBP',
    'IRR',
    'AED',
    'SAR',
    'TRY',
    'CNY',
    'CHF',
    'CAD',
    'AUD',
    'INR',
    'JPY',
  ];

  @override
  void initState() {
    super.initState();

    final settings = widget.controller.settings;

    _companyNameController = TextEditingController(
      text: settings.companyName,
    );

    _branchNameController = TextEditingController(
      text: settings.branchName,
    );

    _selectedCurrencyCode = settings.baseCurrencyCode;
  }

  @override
  void dispose() {
    _companyNameController.dispose();
    _branchNameController.dispose();
    super.dispose();
  }

  List<String> get _currencyOptions {
    if (_supportedCurrencies.contains(_selectedCurrencyCode)) {
      return _supportedCurrencies;
    }

    return [
      _selectedCurrencyCode,
      ..._supportedCurrencies,
    ];
  }

  String _themeLabel(ZunoThemeName theme) {
    return switch (theme) {
      ZunoThemeName.ocean => 'Ocean',
      ZunoThemeName.titanium => 'Titanium',
      ZunoThemeName.champagne => 'Champagne',
      ZunoThemeName.aurora => 'Aurora',
      ZunoThemeName.ruby => 'Ruby',
      ZunoThemeName.arctic => 'Arctic',
    };
  }

  Future<void> _saveCompanySettings() async {
    FocusScope.of(context).unfocus();

    setState(() {
      _hasSaved = false;
    });

    final success = await widget.controller.update(
      companyName: _companyNameController.text.trim(),
      branchName: _branchNameController.text.trim(),
      baseCurrencyCode: _selectedCurrencyCode,
    );

    if (!mounted) {
      return;
    }

    setState(() {
      _hasSaved = success;
    });
  }

  Widget _buildCompanyInformation(
    BuildContext context,
    AppLocalizations l10n,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.companyName,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _companyNameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.companyName,
                prefixIcon: Icon(
                  Icons.business_outlined,
                  color: colors.primary,
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) {
                setState(() {
                  _hasSaved = false;
                });
              },
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _branchNameController,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(
                labelText: l10n.branchName,
                prefixIcon: Icon(
                  Icons.store_outlined,
                  color: colors.primary,
                ),
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) {
                setState(() {
                  _hasSaved = false;
                });
              },
            ),
            const SizedBox(height: 18),
            DropdownButtonFormField<String>(
              initialValue: _selectedCurrencyCode,
              decoration: InputDecoration(
                labelText: l10n.baseCurrency,
                prefixIcon: Icon(
                  Icons.currency_exchange_outlined,
                  color: colors.primary,
                ),
                border: const OutlineInputBorder(),
              ),
              items: [
                for (final currency in _currencyOptions)
                  DropdownMenuItem<String>(
                    value: currency,
                    child: Text(currency),
                  ),
              ],
              onChanged: (currencyCode) {
                if (currencyCode == null) {
                  return;
                }

                setState(() {
                  _selectedCurrencyCode = currencyCode;
                  _hasSaved = false;
                });
              },
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: widget.controller.isSaving
                    ? null
                    : _saveCompanySettings,
                icon: const Icon(Icons.save_outlined),
                label: Text(l10n.save),
              ),
            ),
            if (_hasSaved) ...[
              const SizedBox(height: 14),
              Row(
                children: [
                  Icon(
                    Icons.check_circle_outline,
                    color: colors.primary,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.preferencesSaved,
                      style: TextStyle(
                        color: colors.primary,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAppearanceSettings(
    BuildContext context,
    AppLocalizations l10n,
    ZunoSettings settings,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.appearance,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 8),
        Text(
          l10n.appearanceDescription,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        const SizedBox(height: 20),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.colorTheme,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 9,
                  runSpacing: 9,
                  children: [
                    for (final theme in ZunoThemeName.values)
                      ChoiceChip(
                        label: Text(_themeLabel(theme)),
                        selected: settings.themeName == theme,
                        onSelected: (selected) {
                          if (selected) {
                            widget.controller.update(themeName: theme);
                          }
                        },
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Card(
          child: SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            secondary: Icon(
              settings.themeMode == ZunoThemeMode.dark
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined,
              color: colors.primary,
            ),
            title: Text(l10n.theme),
            subtitle: Text(
              settings.themeMode == ZunoThemeMode.dark
                  ? l10n.darkAppearanceEnabled
                  : l10n.lightAppearanceEnabled,
            ),
            value: settings.themeMode == ZunoThemeMode.dark,
            onChanged: (isDark) {
              widget.controller.update(
                themeMode: isDark
                    ? ZunoThemeMode.dark
                    : ZunoThemeMode.light,
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: AnimatedBuilder(
        animation: widget.controller,
        builder: (context, child) {
          final settings = widget.controller.settings;

          final selectedLanguage =
              const ['en', 'fa', 'ar'].contains(settings.languageCode)
                  ? settings.languageCode
                  : 'en';

          return ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                l10n.language,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: DropdownButtonFormField<String>(
                    key: ValueKey<String>('language-$selectedLanguage'),
                    initialValue: selectedLanguage,
                    decoration: InputDecoration(
                      labelText: l10n.language,
                      prefixIcon: const Icon(Icons.language),
                      border: const OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'en',
                        child: Text('English'),
                      ),
                      DropdownMenuItem(
                        value: 'fa',
                        child: Text('پارسی'),
                      ),
                      DropdownMenuItem(
                        value: 'ar',
                        child: Text('العربية'),
                      ),
                    ],
                    onChanged: (languageCode) {
                      if (languageCode != null) {
                        widget.controller.update(
                          languageCode: languageCode,
                        );
                      }
                    },
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Text(
                l10n.companyName,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              _buildCompanyInformation(context, l10n),
              const SizedBox(height: 28),
              _buildAppearanceSettings(
                context,
                l10n,
                settings,
              ),
              const SizedBox(height: 24),
              if (widget.controller.isSaving)
                Row(
                  children: [
                    const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(l10n.savingSettings),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _ModulePlaceholderPage extends StatelessWidget {
  const _ModulePlaceholderPage({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appName),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 64,
                color: colors.primary,
              ),
              const SizedBox(height: 20),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                l10n.modulePreparing,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
