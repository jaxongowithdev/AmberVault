// FolioDesk - Dashboard Screen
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
          loading: () => const Text('FolioDesk'),
          error: (_, __) => const Text('FolioDesk'),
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
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 16),
              decoration: const BoxDecoration(
                color: Color(0xFF1C1A17),
                border: Border(left: BorderSide(color: Color(0xFFC4371A), width: 6)),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ON THE BENCH',
                    style: TextStyle(
                      color: Color(0xFFD9CBB8),
                      fontSize: 12,
                      letterSpacing: 1.4,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'FolioDesk bench',
                    style: TextStyle(
                      color: Color(0xFFFBF7F1),
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'American Typewriter',
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Books, clients, and deliveries stay on this device.',
                    style: TextStyle(color: Color(0xFFD9CBB8), height: 1.3),
                  ),
                ],
              ),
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
                      'Books on the bench',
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
                            color: const Color(0xFF1C1A17),
                          ),
                        ),
                        const SizedBox(width: 12),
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
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            title: 'In press',
                            value: '$rentedCount',
                            icon: Icons.shopping_bag,
                            color: const Color(0xFFC4371A),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            title: 'Repair',
                            value: '$maintenanceCount',
                            icon: Icons.build,
                            color: const Color(0xFF8A8178),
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
                      'Open jobs',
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
                            color: const Color(0xFF1C1A17),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            title: 'Due Today',
                            value: '$todayReturns',
                            icon: Icons.today,
                            color: const Color(0xFFB86A1A),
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
            // Bench tasks
            Text(
              'Bench tasks',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _QuickActionButton(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Book',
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
                  label: 'Open Job',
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
                  label: 'Deliver Book',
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
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      decoration: const BoxDecoration(
        color: Color(0xFFFBF7F1),
        border: Border(top: BorderSide(color: Color(0xFFC4371A), width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  style: const TextStyle(
                    fontFamily: 'American Typewriter',
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1C1A17),
                  ),
                ),
              ),
              Icon(icon, color: color, size: 16),
            ],
          ),
          Text(title, style: const TextStyle(color: Color(0xFF6E6458), fontSize: 13)),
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
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF1C1A17),
          side: const BorderSide(color: Color(0xFF1C1A17)),
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
          shape: const RoundedRectangleBorder(),
        ),
      ),
    );
  }
}
