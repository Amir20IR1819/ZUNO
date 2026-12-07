
import 'package:material_ui/material_ui.dart';

class ZunoDashboardPage extends StatelessWidget {
  const ZunoDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isWide = MediaQuery.sizeOf(context).width >= 900;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'ZUNO',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 3,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CircleAvatar(
              backgroundColor: colors.primaryContainer,
              child: Icon(
                Icons.person_outline,
                color: colors.onPrimaryContainer,
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(isWide ? 28 : 16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Business overview',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Welcome to your business workspace.',
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 28),

                  const _SectionTitle(
                    title: 'Business performance',
                    subtitle: 'Your key business indicators',
                  ),
                  const SizedBox(height: 16),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns =
                          constraints.maxWidth >= 1000
                              ? 4
                              : constraints.maxWidth >= 600
                                  ? 2
                                  : 1;

                      return GridView.count(
                        crossAxisCount: columns,
                        crossAxisSpacing: 14,
                        mainAxisSpacing: 14,
                        childAspectRatio:
                            columns == 1 ? 3.2 : 1.65,
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        children: const [
                          _MetricCard(
                            title: 'Total sales',
                            value: '0.00',
                            detail: 'No transactions yet',
                            icon: Icons.trending_up,
                          ),
                          _MetricCard(
                            title: 'Orders',
                            value: '0',
                            detail: 'Orders received',
                            icon: Icons.receipt_long_outlined,
                          ),
                          _MetricCard(
                            title: 'Customers',
                            value: '0',
                            detail: 'Registered customers',
                            icon: Icons.people_outline,
                          ),
                          _MetricCard(
                            title: 'Inventory items',
                            value: '0',
                            detail: 'Products in catalog',
                            icon: Icons.inventory_2_outlined,
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  const _SectionTitle(
                    title: 'Business modules',
                    subtitle: 'Manage your daily operations',
                  ),
                  const SizedBox(height: 16),

                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns =
                          constraints.maxWidth >= 1000
                              ? 4
                              : constraints.maxWidth >= 600
                                  ? 3
                                  : 2;

                      return GridView.count(
                        crossAxisCount: columns,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.35,
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        children: const [
                          _ModuleCard(
                            title: 'Sales',
                            icon: Icons.point_of_sale_outlined,
                          ),
                          _ModuleCard(
                            title: 'Inventory',
                            icon: Icons.warehouse_outlined,
                          ),
                          _ModuleCard(
                            title: 'Customers',
                            icon: Icons.groups_outlined,
                          ),
                          _ModuleCard(
                            title: 'Purchasing',
                            icon: Icons.shopping_cart_outlined,
                          ),
                          _ModuleCard(
                            title: 'Accounting',
                            icon: Icons.account_balance_outlined,
                          ),
                          _ModuleCard(
                            title: 'Visitors',
                            icon: Icons.route_outlined,
                          ),
                          _ModuleCard(
                            title: 'Reports',
                            icon: Icons.analytics_outlined,
                          ),
                          _ModuleCard(
                            title: 'AI Assistant',
                            icon: Icons.auto_awesome_outlined,
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 32),

                  const _SectionTitle(
                    title: 'Recent activity',
                    subtitle: 'Your latest business events',
                  ),
                  const SizedBox(height: 16),

                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(
                              Icons.inbox_outlined,
                              size: 42,
                              color: colors.onSurfaceVariant,
                            ),
                            const SizedBox(height: 12),
                            const Text(
                              'No activity yet',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Your business activity will appear here.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 13,
            color: colors.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.title,
    required this.value,
    required this.detail,
    required this.icon,
  });

  final String title;
  final String value;
  final String detail;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(icon, color: colors.primary, size: 21),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.onSurfaceVariant,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              value,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              detail,
              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.title,
    required this.icon,
  });

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {},
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 29,
                color: colors.primary,
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
