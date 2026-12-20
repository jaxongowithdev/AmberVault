// InkHarbor - Dashboard Screen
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
          loading: () => const Text('InkHarbor'),
          error: (_, __) => const Text('InkHarbor'),
        ),
        actions: [
          IconButton(
            key: const ValueKey('settings_button'),
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AppPreferences()));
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
            const Text(
              'INKHARBOR',
              style: TextStyle(
                fontFamily: 'American Typewriter',
                letterSpacing: 4,
                fontSize: 13,
                color: Color(0xFFC23B22),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Press floor',
              style: TextStyle(
                fontFamily: 'American Typewriter',
                fontSize: 34,
                fontWeight: FontWeight.w700,
                height: 1,
              ),
            ),
            const SizedBox(height: 6),
            const Divider(thickness: 2, color: Color(0xFF1A1A1A)),
            const Text(
              'Plates, clients, and filed jobs stay on this device.',
              style: TextStyle(fontFamily: 'American Typewriter', fontSize: 15),
            ),
            const SizedBox(height: 16),
            equipmentAsync.when(
              data: (equipment) {
                final total = equipment.length;
                final ready = equipment.where((e) => e.status == RentalConstants.equipmentAvailable).length;
                final printing = equipment.where((e) => e.status == RentalConstants.equipmentRented).length;
                final idle = equipment.where((e) => e.status == RentalConstants.equipmentMaintenance).length;
                return Column(
                  children: [
                    _InkRow(label: 'Plates on the floor', value: '$total'),
                    _InkRow(label: 'Ready', value: '$ready'),
                    _InkRow(label: 'Printing', value: '$printing'),
                    _InkRow(label: 'Idle', value: '$idle'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 12),
            rentalsAsync.when(
              data: (rentals) {
                final active = rentals.where((r) => r.status == RentalConstants.statusActive).length;
                final overdue = rentals.where((r) {
                  if (r.status != RentalConstants.statusActive) return false;
                  return r.expectedReturnDate.isBefore(DateTime.now());
                }).length;
                return Column(
                  children: [
                    _InkRow(label: 'Open jobs', value: '$active'),
                    _InkRow(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _InkAction(
                  key: const ValueKey('add_equipment_button'),
                  label: 'Add Plate',
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EquipmentFormScreen())),
                ),
                _InkAction(
                  key: const ValueKey('create_rental_button'),
                  label: 'Open Job',
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateRentalScreen())),
                ),
                _InkAction(
                  key: const ValueKey('add_customer_button'),
                  label: 'Add Client',
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerFormScreen())),
                ),
                _InkAction(
                  key: const ValueKey('process_return_button'),
                  label: 'File Plate',
                  onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RentalListView())),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _InkRow extends StatelessWidget {
  final String label;
  final String value;
  const _InkRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'American Typewriter', fontSize: 18))),
          Text(value, style: const TextStyle(fontFamily: 'American Typewriter', fontSize: 24, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _InkAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _InkAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: (MediaQuery.of(context).size.width - 40) / 2,
      child: FilledButton(
        onPressed: onPressed,
        style: FilledButton.styleFrom(
          backgroundColor: const Color(0xFF1A1A1A),
          foregroundColor: const Color(0xFFF4EFE4),
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
        child: Text(label),
      ),
    );
  }
}
