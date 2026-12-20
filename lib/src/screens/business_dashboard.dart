// FernCrate - Dashboard Screen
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
          loading: () => const Text('FernCrate'),
          error: (_, __) => const Text('FernCrate'),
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
                color: const Color(0xFF1B4332),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FERNCRATE SHED',
                    style: TextStyle(
                      fontFamily: 'Avenir Next',
                      letterSpacing: 1.8,
                      fontSize: 12,
                      color: Color(0xFF95D5B2),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Plants in the crates',
                    style: TextStyle(
                      fontFamily: 'Avenir Next',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF4F1E8),
                      height: 1.05,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Plants, growers, and returns stay on this device.',
                    style: TextStyle(
                        fontFamily: 'Avenir Next',
                        fontSize: 15,
                        color: Color(0xFFD8E2D0)),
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
                    _CrateChip(label: 'Plants', value: '$total'),
                    _CrateChip(label: 'Ready', value: '$ready'),
                    _CrateChip(label: 'On hold', value: '$held'),
                    _CrateChip(label: 'Resting', value: '$rest'),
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
                return Column(
                  children: [
                    _CrateRow(label: 'Open holds', value: '$active'),
                    _CrateRow(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _CrateAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Plant',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _CrateAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Hold',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _CrateAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Grower',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _CrateAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Plant',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _CrateChip extends StatelessWidget {
  final String label;
  final String value;
  const _CrateChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: (MediaQuery.of(context).size.width - 42) / 2,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD8E2D0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Avenir Next',
                  color: Color(0xFF2D6A4F),
                  fontSize: 14)),
          const SizedBox(height: 8),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Avenir Next',
                  color: Color(0xFF1B4332),
                  fontSize: 28,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _CrateRow extends StatelessWidget {
  final String label;
  final String value;
  const _CrateRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF95D5B2),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontFamily: 'Avenir Next',
                      fontSize: 16,
                      color: Color(0xFF1B4332)))),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Avenir Next',
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1B4332))),
        ],
      ),
    );
  }
}

class _CrateAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _CrateAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF2D6A4F),
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Avenir Next', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
