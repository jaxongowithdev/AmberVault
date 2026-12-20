// TideBin - Dashboard Screen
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
          loading: () => const Text('TideBin'),
          error: (_, __) => const Text('TideBin'),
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
              'TIDE POOL BIN',
              style: TextStyle(
                fontFamily: 'Trebuchet MS',
                letterSpacing: 1.8,
                fontSize: 12,
                color: Color(0xFF0E5C6B),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Specimens in the bin',
              style: TextStyle(
                fontFamily: 'Trebuchet MS',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Color(0xFF16343A),
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Specimens, collectors, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Trebuchet MS',
                fontSize: 15,
                color: Color(0xFF4A6468),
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
                    _TideChip(label: 'Specimens', value: '$total'),
                    _TideChip(label: 'Ready', value: '$ready'),
                    _TideChip(label: 'On hold', value: '$held'),
                    _TideChip(label: 'Resting', value: '$rest'),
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
                    _TideChip(label: 'Open holds', value: '$active'),
                    _TideChip(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _TideAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Specimen',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _TideAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Hold',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _TideAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Collector',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _TideAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Specimen',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _TideChip extends StatelessWidget {
  final String label;
  final String value;
  const _TideChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 132,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE8D7B8),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFC5D5D2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Trebuchet MS',
                  color: Color(0xFF4A6468),
                  fontSize: 13)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Trebuchet MS',
                  color: Color(0xFF0E5C6B),
                  fontSize: 24,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _TideAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _TideAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF0E5C6B),
            foregroundColor: const Color(0xFFF4F7F6),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Trebuchet MS', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
