// LinenPress - Dashboard Screen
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
          loading: () => const Text('LinenPress'),
          error: (_, __) => const Text('LinenPress'),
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
              'LINEN PRESS ROOM',
              style: TextStyle(
                fontFamily: 'American Typewriter',
                letterSpacing: 1.4,
                fontSize: 12,
                color: Color(0xFF1F3A5F),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Bolts on the press',
              style: TextStyle(
                fontFamily: 'American Typewriter',
                fontSize: 26,
                fontWeight: FontWeight.w700,
                color: Color(0xFF2C2C2C),
                height: 1.1,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Bolts, tailors, and returns stay on this device.',
              style: TextStyle(
                fontFamily: 'American Typewriter',
                fontSize: 14,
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
                    _PressChip(label: 'Bolts', value: '$total'),
                    _PressChip(label: 'Ready', value: '$ready'),
                    _PressChip(label: 'On loan', value: '$held'),
                    _PressChip(label: 'Resting', value: '$rest'),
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
                    _PressChip(label: 'Open loans', value: '$active'),
                    _PressChip(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _PressAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Bolt',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _PressAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Loan',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _PressAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Tailor',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _PressAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Bolt',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _PressChip extends StatelessWidget {
  final String label;
  final String value;
  const _PressChip({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 118,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFEFE6D6),
        borderRadius: BorderRadius.circular(2),
        border: Border.all(color: const Color(0xFFD5CBB8)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'American Typewriter',
                  color: Color(0xFF5C5346),
                  fontSize: 12)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'American Typewriter',
                  color: Color(0xFF1F3A5F),
                  fontSize: 22,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _PressAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _PressAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1F3A5F),
            foregroundColor: const Color(0xFFF7F3EA),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(2),
            ),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label,
              style: const TextStyle(
                  fontFamily: 'American Typewriter',
                  fontWeight: FontWeight.w700)),
        ),
      ),
    );
  }
}
