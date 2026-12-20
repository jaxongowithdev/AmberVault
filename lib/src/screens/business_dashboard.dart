// OrchardBin - Dashboard Screen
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
          loading: () => const Text('OrchardBin'),
          error: (_, __) => const Text('OrchardBin'),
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
            const Text(
              'ORCHARD GROVE',
              style: TextStyle(
                fontFamily: 'Didot',
                letterSpacing: 2.2,
                fontSize: 12,
                color: Color(0xFFC23B22),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Crates in the bin',
              style: TextStyle(
                fontFamily: 'Didot',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2F5D3A),
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Crates, growers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Didot',
                fontSize: 15,
                color: Color(0xFF5C5346),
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
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _GroveChip(label: 'Crates', value: '$total'),
                    _GroveChip(label: 'Ready', value: '$ready'),
                    _GroveChip(label: 'On hold', value: '$held'),
                    _GroveChip(label: 'Resting', value: '$rest'),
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
                return Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _GroveChip(label: 'Open holds', value: '$active'),
                    _GroveChip(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _GroveAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Crate',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _GroveAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Hold',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _GroveAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Grower',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _GroveAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Crate',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _GroveChip extends StatelessWidget {
  final String label;
  final String value;
  const _GroveChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFD7E4C8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFC9D4B8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Didot',
                  color: Color(0xFF5C5346),
                  fontSize: 13)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Didot',
                  color: Color(0xFFC23B22),
                  fontSize: 24,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _GroveAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _GroveAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF2F5D3A),
            foregroundColor: const Color(0xFFF6EFE4),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Didot', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
