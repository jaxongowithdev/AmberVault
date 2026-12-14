// TrayBook - Dashboard Screen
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
          loading: () => const Text('TrayBook'),
          error: (_, __) => const Text('TrayBook'),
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
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'IN THE LAB',
                  style: TextStyle(
                    color: Color(0xFFE8A317),
                    fontSize: 12,
                    letterSpacing: 2.4,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Baskerville',
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'TrayBook lab',
                  style: TextStyle(
                    color: Color(0xFFF3E6C8),
                    fontSize: 26,
                    height: 1.05,
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Baskerville',
                  ),
                ),
                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 2,
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: Color(0xFFE8A317)),
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Rolls, clients, and hangs stay on this device.',
                  style: TextStyle(color: Color(0xFFC4B39A), height: 1.35, fontSize: 15),
                ),
              ],
            ),
            const SizedBox(height: 18),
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
                      'Rolls in the lab',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Total',
                            value: '$totalEquipment',
                            icon: Icons.inventory_2,
                            color: const Color(0xFFF3E6C8),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            title: 'Available',
                            value: '$availableCount',
                            icon: Icons.check_circle,
                            color: const Color(0xFFE8A317),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Souped',
                            value: '$rentedCount',
                            icon: Icons.shopping_bag,
                            color: const Color(0xFFE8A317),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            title: 'Hold',
                            value: '$maintenanceCount',
                            icon: Icons.build,
                            color: const Color(0xFF8A7560),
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
            const SizedBox(height: 24),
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
                      'Open orders',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Active',
                            value: '$activeRentals',
                            icon: Icons.pending_actions,
                            color: const Color(0xFFF3E6C8),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            title: 'Due Today',
                            value: '$todayReturns',
                            icon: Icons.today,
                            color: const Color(0xFFE8A317),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _StatCard(
                      title: 'Overdue',
                      value: '$overdueRentals',
                      icon: Icons.warning,
                      color: const Color(0xFFB42318),
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 24),
            // Lab tasks
            Text(
              'Lab tasks',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _QuickActionButton(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Roll',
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
                  label: 'Open Order',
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
                  label: 'Hang Roll',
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
      padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
      decoration: const BoxDecoration(
        color: Color(0xFF2A1C12),
        border: Border(top: BorderSide(color: Color(0xFFE8A317), width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Baskerville',
              fontSize: 28,
              height: 1,
              fontWeight: FontWeight.w600,
              color: Color(0xFFE8A317),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(color: Color(0xFFC4B39A), fontSize: 12),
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
      child: FilledButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: Text(label),
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFFE8A317),
          foregroundColor: const Color(0xFF1A120C),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          shape: const RoundedRectangleBorder(),
        ),
      ),
    );
  }
}
