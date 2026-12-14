// CaseBook - Dashboard Screen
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
          loading: () => const Text('CaseBook'),
          error: (_, __) => const Text('CaseBook'),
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
            Container(
              width: double.infinity,
              color: const Color(0xFF1C1C1C),
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'IN THE CASE',
                    style: TextStyle(
                      color: Color(0xFFC8372D),
                      fontSize: 13,
                      letterSpacing: 2.4,
                      fontFamily: 'Copperplate',
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'CaseBook shop',
                    style: TextStyle(
                      color: Color(0xFFFBF8F2),
                      fontSize: 28,
                      height: 1.05,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Copperplate',
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Sorts, printers, and proofs stay on this device.',
                    style: TextStyle(color: Color(0xFFD9D2C5), height: 1.3, fontSize: 15, fontFamily: 'Copperplate'),
                  ),
                ],
              ),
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
                      'Sorts in the case',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Total',
                            value: '$totalEquipment',
                            icon: Icons.inventory_2,
                            color: const Color(0xFFC8372D),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            title: 'Available',
                            value: '$availableCount',
                            icon: Icons.check_circle,
                            color: const Color(0xFF2F6B4F),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Locked',
                            value: '$rentedCount',
                            icon: Icons.shopping_bag,
                            color: const Color(0xFFC8372D),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            title: 'Nick',
                            value: '$maintenanceCount',
                            icon: Icons.build,
                            color: const Color(0xFF7A736C),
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
                      'Open forms',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'Active',
                            value: '$activeRentals',
                            icon: Icons.pending_actions,
                            color: const Color(0xFFC8372D),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _StatCard(
                            title: 'Due Today',
                            value: '$todayReturns',
                            icon: Icons.today,
                            color: const Color(0xFFC8372D),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _StatCard(
                      title: 'Overdue',
                      value: '$overdueRentals',
                      icon: Icons.warning,
                      color: const Color(0xFFC8372D),
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 14),
            // Case tasks
            Text(
              'Case tasks',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _QuickActionButton(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Sort',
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
                  label: 'Open Form',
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
                  label: 'Add Printer',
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
                  label: 'Proof Sort',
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
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      color: const Color(0xFF1C1C1C),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontFamily: 'Copperplate',
              fontSize: 22,
              height: 1,
              color: Color(0xFFFBF8F2),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Icon(icon, color: color, size: 14),
              const SizedBox(width: 6),
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'Copperplate',
                  fontSize: 13,
                  letterSpacing: 0.8,
                  color: Color(0xFFC8372D),
                ),
              ),
            ],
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
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 16),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF1C1C1C),
          backgroundColor: const Color(0xFFFBF8F2),
          side: const BorderSide(color: Color(0xFF1C1C1C), width: 1.4),
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
      ),
    );
  }
}
