// MapBook - Dashboard Screen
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
          loading: () => const Text('MapBook'),
          error: (_, __) => const Text('MapBook'),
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
                Container(width: 18, height: 4, color: const Color(0xFFE2B43A)),
                const SizedBox(height: 8),
                const Text(
                  'IN THE LOCKER',
                  style: TextStyle(
                    color: Color(0xFF14342B),
                    fontSize: 12,
                    letterSpacing: 2.2,
                    fontFamily: 'Times New Roman',
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'MapBook room',
                  style: TextStyle(
                    color: Color(0xFF14342B),
                    fontSize: 32,
                    height: 1.05,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Times New Roman',
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Charts, readers, and rolls stay on this device.',
                  style: TextStyle(color: Color(0xFF5C6B64), height: 1.3, fontSize: 16, fontFamily: 'Times New Roman'),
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
                      'Charts in the locker',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7FBF8),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF14342B)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              title: 'Total',
                              value: '$totalEquipment',
                              icon: Icons.inventory_2,
                              color: const Color(0xFF14342B),
                            ),
                          ),
                          Container(width: 1, height: 46, color: const Color(0xFFC9D6CE)),
                          Expanded(
                            child: _StatCard(
                              title: 'Available',
                              value: '$availableCount',
                              icon: Icons.check_circle,
                              color: const Color(0xFF1F6B4A),
                            ),
                          ),
                          Container(width: 1, height: 46, color: const Color(0xFFC9D6CE)),
                          Expanded(
                            child: _StatCard(
                              title: 'Out',
                              value: '$rentedCount',
                              icon: Icons.shopping_bag,
                              color: const Color(0xFFE2B43A),
                            ),
                          ),
                          Container(width: 1, height: 46, color: const Color(0xFFC9D6CE)),
                          Expanded(
                            child: _StatCard(
                              title: 'Mend',
                              value: '$maintenanceCount',
                              icon: Icons.build,
                              color: const Color(0xFF7D8A84),
                            ),
                          ),
                        ],
                      ),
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
                      'Open loans',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7FBF8),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: const Color(0xFF14342B)),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              title: 'Active',
                              value: '$activeRentals',
                              icon: Icons.pending_actions,
                              color: const Color(0xFF14342B),
                            ),
                          ),
                          Container(width: 1, height: 46, color: const Color(0xFFC9D6CE)),
                          Expanded(
                            child: _StatCard(
                              title: 'Due Today',
                              value: '$todayReturns',
                              icon: Icons.today,
                              color: const Color(0xFFE2B43A),
                            ),
                          ),
                          Container(width: 1, height: 46, color: const Color(0xFFC9D6CE)),
                          Expanded(
                            child: _StatCard(
                              title: 'Overdue',
                              value: '$overdueRentals',
                              icon: Icons.warning,
                              color: const Color(0xFFC46B3A),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 14),
            // Room tasks
            Text(
              'Room tasks',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Column(
              children: [
                _QuickActionButton(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Chart',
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
                  label: 'Open Loan',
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
                  label: 'Add Reader',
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
                  label: 'Roll Chart',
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
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 2),
      child: Column(
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Times New Roman',
              fontSize: 22,
              height: 1,
              color: Color(0xFF14342B),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Times New Roman',
              fontSize: 11,
              color: Color(0xFF5C6B64),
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
    return InkWell(
      onTap: onPressed,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: Color(0xFFC9D6CE))),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: const Color(0xFF14342B)),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontFamily: 'Times New Roman',
                  fontSize: 17,
                  color: Color(0xFF14342B),
                ),
              ),
            ),
            const Icon(Icons.east, size: 16, color: Color(0xFFE2B43A)),
          ],
        ),
      ),
    );
  }
}
