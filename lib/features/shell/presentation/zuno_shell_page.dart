
import 'package:material_ui/material_ui.dart';

import '../../dashboard/presentation/zuno_dashboard_page.dart';

class ZunoShellPage extends StatefulWidget {
  const ZunoShellPage({super.key});

  @override
  State<ZunoShellPage> createState() => _ZunoShellPageState();
}

class _ZunoShellPageState extends State<ZunoShellPage> {
  int _selectedIndex = 0;

  static const List<String> _moduleNames = [
    'Dashboard',
    'Sales',
    'Inventory',
    'Customers',
    'Purchasing',
    'Accounting',
    'Visitors',
    'Reports',
    'AI Assistant',
  ];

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
      return const _ModulePlaceholderPage(
        title: 'Settings',
        icon: Icons.settings_outlined,
      );
    }

    return _ModulePlaceholderPage(
      title: _moduleNames[_selectedIndex],
      icon: _moduleIcons[_selectedIndex],
    );
  }

  Widget _buildBrandHeader() {
    final colors = Theme.of(context).colorScheme;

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
                'ZUNO',
                style: TextStyle(
                  color: colors.onSurface,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
              Text(
                'BUSINESS PLATFORM',
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                  fontSize: 9,
                  letterSpacing: 1.5,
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
                  'Your Company',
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
                  'Main Branch',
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
                  _buildSectionLabel('Workspace'),
                  _buildNavigationItem(
                    index: 0,
                    title: 'Dashboard',
                    icon: _moduleIcons[0],
                  ),
                  _buildSectionLabel('Business operations'),
                  for (int i = 1; i <= 6; i++)
                    _buildNavigationItem(
                      index: i,
                      title: _moduleNames[i],
                      icon: _moduleIcons[i],
                    ),
                  _buildSectionLabel('Intelligence'),
                  for (int i = 7; i <= 8; i++)
                    _buildNavigationItem(
                      index: i,
                      title: _moduleNames[i],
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
              title: 'Settings',
              icon: Icons.settings_outlined,
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Text(
              'ZUNO  •  Version 1.0.0',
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
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) {
        return SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: Text(
                  'ZUNO Modules',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              for (int i = 3; i < _moduleNames.length; i++)
                ListTile(
                  leading: Icon(_moduleIcons[i]),
                  title: Text(_moduleNames[i]),
                  selected: _selectedIndex == i,
                  onTap: () {
                    Navigator.pop(sheetContext);
                    _selectModule(i);
                  },
                ),
              const Divider(),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: const Text('Settings'),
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
    final isWide = MediaQuery.sizeOf(context).width >= 900;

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

    final bottomSelectedIndex = _selectedIndex <= 2
        ? _selectedIndex
        : 3;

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
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.point_of_sale_outlined),
            selectedIcon: Icon(Icons.point_of_sale),
            label: 'Sales',
          ),
          NavigationDestination(
            icon: Icon(Icons.warehouse_outlined),
            selectedIcon: Icon(Icons.warehouse),
            label: 'Stock',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps_outlined),
            selectedIcon: Icon(Icons.apps),
            label: 'More',
          ),
        ],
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

    return Scaffold(
      appBar: AppBar(
        title: const Text('ZUNO'),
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
                'This module is being prepared.',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
