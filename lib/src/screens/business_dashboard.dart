// CopperStill - Dashboard Screen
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
          loading: () => const Text('CopperStill'),
          error: (_, __) => const Text('CopperStill'),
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
              'COPPER STILLHOUSE',
              style: TextStyle(
                fontFamily: 'Palatino',
                letterSpacing: 1.8,
                fontSize: 12,
                color: Color(0xFFB87333),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Stills on the floor',
              style: TextStyle(
                fontFamily: 'Palatino',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Color(0xFF1C1917),
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Stills, distillers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Palatino',
                fontSize: 15,
                color: Color(0xFF78716C),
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
                final batched = equipment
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
                    _StillChip(label: 'Stills', value: '$total'),
                    _StillChip(label: 'Ready', value: '$ready'),
                    _StillChip(label: 'On batch', value: '$batched'),
                    _StillChip(label: 'Resting', value: '$rest'),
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
                    _StillChip(label: 'Open batches', value: '$active'),
                    _StillChip(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _StillAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Still',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _StillAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Batch',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _StillAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Distiller',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _StillAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Still',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _StillChip extends StatelessWidget {
  final String label;
  final String value;
  const _StillChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF3E6D0),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: const Color(0xFFD6C4A8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Palatino',
                  color: Color(0xFF78716C),
                  fontSize: 13)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Palatino',
                  color: Color(0xFFB87333),
                  fontSize: 24,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _StillAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _StillAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFFB87333),
            side: const BorderSide(color: Color(0xFFB87333), width: 1.4),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(4),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Palatino', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
