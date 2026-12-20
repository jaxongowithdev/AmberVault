// FlintMill - Dashboard Screen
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
          loading: () => const Text('FlintMill'),
          error: (_, __) => const Text('FlintMill'),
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
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF5C5346),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'FLINT MILLHOUSE',
                    style: TextStyle(
                      fontFamily: 'Gill Sans',
                      letterSpacing: 1.6,
                      fontSize: 12,
                      color: Color(0xFFC4A35A),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Stones turning today',
                    style: TextStyle(
                      fontFamily: 'Gill Sans',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF6F3EC),
                      height: 1.05,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Stones, millers, and returns stay on this device.',
                    style: TextStyle(
                      fontFamily: 'Gill Sans',
                      fontSize: 15,
                      color: Color(0xFFD9D2C5),
                    ),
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
                final grinding = equipment
                    .where((e) => e.status == RentalConstants.equipmentRented)
                    .length;
                final rest = equipment
                    .where(
                        (e) => e.status == RentalConstants.equipmentMaintenance)
                    .length;
                return GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.7,
                  children: [
                    _MillTile(label: 'Stones', value: '$total'),
                    _MillTile(label: 'Ready', value: '$ready'),
                    _MillTile(label: 'Grinding', value: '$grinding'),
                    _MillTile(label: 'Resting', value: '$rest'),
                  ],
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (error, _) => Center(child: Text('Error: $error')),
            ),
            const SizedBox(height: 10),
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
                        child: _MillTile(label: 'Open grinds', value: '$active')),
                    const SizedBox(width: 10),
                    Expanded(
                        child: _MillTile(label: 'Overdue', value: '$overdue')),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 18),
            _MillAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Stone',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _MillAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Grind',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _MillAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Miller',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _MillAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Stone',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _MillTile extends StatelessWidget {
  final String label;
  final String value;
  const _MillTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFE7E1D6),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFC9C0B2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Gill Sans',
                  color: Color(0xFF5C5346),
                  fontSize: 13)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Gill Sans',
                  color: Color(0xFF2A2723),
                  fontSize: 24,
                  fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _MillAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _MillAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFC4A35A),
            foregroundColor: const Color(0xFF2A2723),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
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
