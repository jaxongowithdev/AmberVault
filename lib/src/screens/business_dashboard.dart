// ReedHarbor - Dashboard Screen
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
          loading: () => const Text('ReedHarbor'),
          error: (_, __) => const Text('ReedHarbor'),
        ),
        actions: [
          IconButton(
            key: const ValueKey('settings_button'),
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const AppPreferences()));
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
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF0B1F3A),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'REEDHARBOR DOCK',
                    style: TextStyle(
                      fontFamily: 'Gill Sans',
                      letterSpacing: 1.6,
                      fontSize: 12,
                      color: Color(0xFF7FDBDA),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Slips along the pier',
                    style: TextStyle(
                      fontFamily: 'Gill Sans',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF3E6C8),
                      height: 1.05,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Slips, skippers, and returns stay on this device.',
                    style: TextStyle(
                        fontFamily: 'Gill Sans',
                        fontSize: 15,
                        color: Color(0xFFD5C7A3)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            equipmentAsync.when(
              data: (equipment) {
                final total = equipment.length;
                final ready = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentAvailable)
                    .length;
                final held = equipment
                    .where((e) => e.status == RentalConstants.equipmentRented)
                    .length;
                final rest = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentMaintenance)
                    .length;
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    _DockTile(label: 'Slips', value: '$total'),
                    _DockTile(label: 'Ready', value: '$ready'),
                    _DockTile(label: 'Booked', value: '$held'),
                    _DockTile(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 12),
            rentalsAsync.when(
              data: (rentals) {
                final active = rentals
                    .where((r) => r.status == RentalConstants.statusActive)
                    .length;
                final overdue = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                return Row(
                  children: [
                    Expanded(
                        child: _DockTile(label: 'Open bookings', value: '$active')),
                    const SizedBox(width: 10),
                    Expanded(child: _DockTile(label: 'Overdue', value: '$overdue')),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _DockAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Slip',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _DockAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Booking',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _DockAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Skipper',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _DockAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Slip',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _DockTile extends StatelessWidget {
  final String label;
  final String value;
  const _DockTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width - 42) / 2,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8EA),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFD5C7A3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Gill Sans',
                  color: Color(0xFF1F6F8B),
                  fontSize: 14)),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Gill Sans',
                  color: Color(0xFF0B1F3A),
                  fontSize: 28,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _DockAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _DockAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF1F6F8B),
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Gill Sans', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
