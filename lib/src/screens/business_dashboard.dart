// BrassBay - Dashboard Screen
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
          loading: () => const Text('BrassBay'),
          error: (_, __) => const Text('BrassBay'),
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
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1F3A),
                border: Border.all(color: const Color(0xFFC9A227), width: 2),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ON THE BENCH',
                    style: TextStyle(
                      color: Color(0xFFC9A227),
                      fontSize: 12,
                      letterSpacing: 2.4,
                      fontFamily: 'Georgia',
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'BrassBay bench',
                    style: TextStyle(
                      color: Color(0xFFF7F1E3),
                      fontSize: 28,
                      height: 1.05,
                      fontWeight: FontWeight.w700,
                      fontFamily: 'Georgia',
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Horns, players, and check-ins stay on this device.',
                    style: TextStyle(
                      color: Color(0xFFD9CBA3),
                      height: 1.3,
                      fontSize: 15,
                      fontFamily: 'Georgia',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            equipmentAsync.when(
              data: (equipment) {
                final totalEquipment = equipment.length;
                final availableCount = equipment.where((e) => e.status == RentalConstants.equipmentAvailable).length;
                final rentedCount = equipment.where((e) => e.status == RentalConstants.equipmentRented).length;
                final maintenanceCount = equipment.where((e) => e.status == RentalConstants.equipmentMaintenance).length;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Horns on the bench', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 1.7,
                      children: [
                        _StatTile(title: 'Total', value: '$totalEquipment', color: const Color(0xFF0B1F3A)),
                        _StatTile(title: 'Ready', value: '$availableCount', color: const Color(0xFF2F6B4F)),
                        _StatTile(title: 'Out', value: '$rentedCount', color: const Color(0xFFC9A227)),
                        _StatTile(title: 'Rest', value: '$maintenanceCount', color: const Color(0xFF6B7280)),
                      ],
                    ),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 16),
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
                    Text('Open tickets', style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    _StatRow(title: 'Active', value: '$activeRentals'),
                    _StatRow(title: 'Due Today', value: '$todayReturns'),
                    _StatRow(title: 'Overdue', value: '$overdueRentals'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 16),
            Text('Bench tasks', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            _TaskButton(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Horn',
              icon: Icons.add,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const EquipmentFormScreen()));
              },
            ),
            _TaskButton(
              key: const ValueKey('create_rental_button'),
              label: 'Open Ticket',
              icon: Icons.confirmation_number_outlined,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateRentalScreen()));
              },
            ),
            _TaskButton(
              key: const ValueKey('add_customer_button'),
              label: 'Add Player',
              icon: Icons.person_add_alt,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerFormScreen()));
              },
            ),
            _TaskButton(
              key: const ValueKey('process_return_button'),
              label: 'Check In Horn',
              icon: Icons.assignment_turned_in_outlined,
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const RentalListView()));
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String title;
  final String value;
  final Color color;

  const _StatTile({
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: const Color(0xFFD9CBA3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFFF7F1E3), fontFamily: 'Georgia', fontSize: 13)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Color(0xFFF7F1E3), fontFamily: 'Georgia', fontSize: 28, height: 1)),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String title;
  final String value;

  const _StatRow({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF2),
        border: Border.all(color: const Color(0xFFD9CBA3)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(title, style: const TextStyle(fontFamily: 'Georgia', fontSize: 16))),
          Text(value, style: const TextStyle(fontFamily: 'Georgia', fontSize: 22, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _TaskButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final VoidCallback onPressed;

  const _TaskButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton.icon(
          onPressed: onPressed,
          icon: Icon(icon, size: 18),
          label: Align(alignment: Alignment.centerLeft, child: Text(label)),
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF0B1F3A),
            side: const BorderSide(color: Color(0xFF0B1F3A)),
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
            shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          ),
        ),
      ),
    );
  }
}
