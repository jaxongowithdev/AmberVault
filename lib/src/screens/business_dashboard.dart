// MapleCask - Dashboard Screen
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
          loading: () => const Text('MapleCask'),
          error: (_, __) => const Text('MapleCask'),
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
              'MAPLE SUGARHOUSE',
              style: TextStyle(
                fontFamily: 'Avenir Next',
                letterSpacing: 1.6,
                fontSize: 12,
                color: Color(0xFFB45309),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Barrels in the sugarhouse',
              style: TextStyle(
                fontFamily: 'Avenir Next',
                fontSize: 28,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3F2A14),
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Barrels, sugarmakers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Avenir Next',
                fontSize: 15,
                color: Color(0xFF7A5A32),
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
                final loaned = equipment
                    .where((e) => e.status == RentalConstants.equipmentRented)
                    .length;
                final rest = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentMaintenance)
                    .length;
                return Column(
                  children: [
                    _MapleStat(label: 'Barrels', value: '$total'),
                    _MapleStat(label: 'Ready', value: '$ready'),
                    _MapleStat(label: 'On loan', value: '$loaned'),
                    _MapleStat(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 8),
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
                    _MapleStat(label: 'Open loans', value: '$active'),
                    _MapleStat(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _MapleAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Barrel',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _MapleAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Loan',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _MapleAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Sugarmaker',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _MapleAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Barrel',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapleStat extends StatelessWidget {
  final String label;
  final String value;
  const _MapleStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF6E7C1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE4C99A)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontFamily: 'Avenir Next',
                    color: Color(0xFF7A5A32),
                    fontSize: 15)),
          ),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Avenir Next',
                  color: Color(0xFFB45309),
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _MapleAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _MapleAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFB45309),
            foregroundColor: const Color(0xFFFFF8EC),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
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
