// AmberVault - Dashboard Screen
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
          loading: () => const Text('AmberVault'),
          error: (_, __) => const Text('AmberVault'),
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
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 24),
          children: [
            const Text(
              'AMBER VAULT',
              style: TextStyle(
                fontFamily: 'Optima',
                letterSpacing: 2.2,
                fontSize: 12,
                color: Color(0xFFE0A106),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Pieces in the case',
              style: TextStyle(
                fontFamily: 'Optima',
                fontSize: 30,
                fontWeight: FontWeight.w700,
                color: Color(0xFF143D2C),
                height: 1.05,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Ambers, keepers, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'Optima',
                fontSize: 15,
                color: Color(0xFF5C6B5E),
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
                    _VaultRow(label: 'Ambers', value: '$total'),
                    _VaultRow(label: 'Ready', value: '$ready'),
                    _VaultRow(label: 'On loan', value: '$loaned'),
                    _VaultRow(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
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
                    _VaultRow(label: 'Open loans', value: '$active'),
                    _VaultRow(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _VaultAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Amber',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _VaultAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Loan',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _VaultAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Keeper',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _VaultAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Amber',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _VaultRow extends StatelessWidget {
  final String label;
  final String value;
  const _VaultRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: const BoxDecoration(
        color: Color(0xFFF7F1E1),
        border: Border(
          left: BorderSide(color: Color(0xFFE0A106), width: 5),
          top: BorderSide(color: Color(0xFFD9CBA8)),
          right: BorderSide(color: Color(0xFFD9CBA8)),
          bottom: BorderSide(color: Color(0xFFD9CBA8)),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    fontFamily: 'Optima',
                    color: Color(0xFF143D2C),
                    fontSize: 16)),
          ),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Optima',
                  color: Color(0xFF143D2C),
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _VaultAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _VaultAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF143D2C),
            foregroundColor: const Color(0xFFF7F1E1),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'Optima', fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
