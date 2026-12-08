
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

  Widget _buildSelectedPage() {
    if (_selectedIndex == 0) {
      return const ZunoDashboardPage();
    }

    return _ModulePlaceholderPage(
      title: _moduleNames[_selectedIndex],
      icon: _moduleIcons[_selectedIndex],
    );
  }

  void _selectModule(int index) {
    setState(() {
      _selectedIndex = index;
    });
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
            NavigationRail(
              selectedIndex: _selectedIndex,
              onDestinationSelected: _selectModule,
              labelType: NavigationRailLabelType.all,
              extended: MediaQuery.sizeOf(context).width >= 1200,
              destinations: [
                for (int i = 0; i < _moduleNames.length; i++)
                  NavigationRailDestination(
                    icon: Icon(_moduleIcons[i]),
                    label: Text(_moduleNames[i]),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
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
