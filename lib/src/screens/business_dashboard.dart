// SeamBook - Dashboard Screen
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import '../utils/rental_constants.dart';
import 'app_preferences.dart';
import 'equipment_form_screen.dart';
import 'customer_form_screen.dart';
import 'create_rental_screen.dart';
import 'rental_list_view.dart';

class BusinessDashboard extends ConsumerWidget {
  const BusinessDashboard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final equipmentAsync = ref.watch(equipmentListProvider);
    final rentalsAsync = ref.watch(rentalOrdersProvider);
    final settingsAsync = ref.watch(settingsProvider);

    return Scaffold(
      appBar: AppBar(
        title: settingsAsync.when(
          data: (settings) => Text(settings.businessName),
          loading: () => const Text('SeamBook'),
          error: (_, __) => const Text('SeamBook'),
        ),
        actions: [
          IconButton(
            key: const ValueKey('settings_button'),
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AppPreferences()),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(equipmentListProvider);
          ref.invalidate(rentalOrdersProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ON THE TABLE',
                  style: TextStyle(
                    color: Color(0xFF2F5D8C),
                    fontSize: 12,
                    letterSpacing: 2.6,
                    fontFamily: 'Courier',
                  ),
                ),
                const SizedBox(height: 6),
                Container(width: 36, height: 2, color: const Color(0xFF2F5D8C)),
                const SizedBox(height: 8),
                const Text(
                  'SeamBook shop',
                  style: TextStyle(
                    color: Color(0xFF2A2420),
                    fontSize: 28,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Courier',
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Garments, clients, and hems stay on this device.',
                  style: TextStyle(color: Color(0xFF6E655C), height: 1.3, fontSize: 15, fontFamily: 'Courier'),
                ),
              ],
            ),
            const SizedBox(height: 12),
            // Statistics Cards
            equipmentAsync.when(
              data: (equipment) {
                final totalEquipment = equipment.length;
                final availableCount = equipment.where((e) => e.status == RentalConstants.equipmentAvailable).length;
                final rentedCount = equipment.where((e) => e.status == RentalConstants.equipmentRented).length;
                final maintenanceCount = equipment.where((e) => e.status == RentalConstants.equipmentMaintenance).length;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Garments on the table',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Total',
                            value: '$totalEquipment',
                            icon: Icons.inventory_2,
                            color: const Color(0xFF2F5D8C),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            title: 'Available',
                            value: '$availableCount',
                            icon: Icons.check_circle,
                            color: const Color(0xFF3E6B4F),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Pinned',
                            value: '$rentedCount',
                            icon: Icons.shopping_bag,
                            color: const Color(0xFF2F5D8C),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            title: 'Alter',
                            value: '$maintenanceCount',
                            icon: Icons.build,
                            color: const Color(0xFF8A8175),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 14),
            rentalsAsync.when(
              data: (rentals) {
                final activeRentals = rentals.where((r) => r.status == RentalConstants.statusActive).length;
                final overdueRentals = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                final todayReturns = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  final today = DateTime.now();
                  final returnDate = r.expectedReturnDate;
                  return returnDate.year == today.year &&
                      returnDate.month == today.month &&
                      returnDate.day == today.day;
                }).length;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Open fittings',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Active',
                            value: '$activeRentals',
                            icon: Icons.pending_actions,
                            color: const Color(0xFF2F5D8C),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            title: 'Due Today',
                            value: '$todayReturns',
                            icon: Icons.today,
                            color: const Color(0xFF2F5D8C),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _StatCard(
                      title: 'Overdue',
                      value: '$overdueRentals',
                      icon: Icons.warning,
                      color: const Color(0xFFA15A4A),
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 14),
            // Shop tasks
            Text(
              'Shop tasks',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _QuickActionButton(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Garment',
                  icon: Icons.add_box,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EquipmentFormScreen(),
                      ),
                    );
                  },
                ),
                _QuickActionButton(
                  key: const ValueKey('create_rental_button'),
                  label: 'Open Fitting',
                  icon: Icons.receipt,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CreateRentalScreen(),
                      ),
                    );
                  },
                ),
                _QuickActionButton(
                  key: const ValueKey('add_customer_button'),
                  label: 'Add Client',
                  icon: Icons.person_add,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CustomerFormScreen(),
                      ),
                    );
                  },
                ),
                _QuickActionButton(
                  key: const ValueKey('process_return_button'),
                  label: 'Hem Garment',
                  icon: Icons.assignment_return,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RentalListView()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFF2F5D8C)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Courier',
              fontSize: 26,
              height: 1,
              color: Color(0xFF2A2420),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Courier',
              fontSize: 11,
              color: Color(0xFF2F5D8C),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _QuickActionButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 52) / 2,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 10, 8, 10),
          decoration: const BoxDecoration(
            color: Color(0xFFFFFCF8),
            border: Border(left: BorderSide(color: Color(0xFF2F5D8C), width: 3)),
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: const Color(0xFF2F5D8C)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontFamily: 'Courier',
                    fontSize: 13,
                    color: Color(0xFF2A2420),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
