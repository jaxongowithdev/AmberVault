// SeedVault - Dashboard Screen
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
          loading: () => const Text('SeedVault'),
          error: (_, __) => const Text('SeedVault'),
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
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF1F3D2B),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SEED VAULT',
                    style: TextStyle(
                      fontFamily: 'Optima',
                      letterSpacing: 2.2,
                      fontSize: 12,
                      color: Color(0xFFC9A227),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Packets on the shelf',
                    style: TextStyle(
                      fontFamily: 'Optima',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFFBF6EA),
                      height: 1.05,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Packets, sowers, and returns stay on this device.',
                    style: TextStyle(
                      fontFamily: 'Optima',
                      fontSize: 15,
                      color: Color(0xFFF4EBD8),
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
                final held = equipment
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
                  childAspectRatio: 1.55,
                  children: [
                    _VaultTile(label: 'Packets', value: '$total'),
                    _VaultTile(label: 'Ready', value: '$ready'),
                    _VaultTile(label: 'On hold', value: '$held'),
                    _VaultTile(label: 'Resting', value: '$rest'),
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
                        child: _VaultTile(label: 'Open holds', value: '$active')),
                    const SizedBox(width: 10),
                    Expanded(
                        child: _VaultTile(label: 'Overdue', value: '$overdue')),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _VaultAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Packet',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const EquipmentFormScreen())),
            ),
            _VaultAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Hold',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CreateRentalScreen())),
            ),
            _VaultAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Sower',
              onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CustomerFormScreen())),
            ),
            _VaultAction(
              key: const ValueKey('process_return_button'),
              label: 'Return Packet',
              onPressed: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _VaultTile extends StatelessWidget {
  final String label;
  final String value;
  const _VaultTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFF4EBD8),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFD8C9A4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,
              style: const TextStyle(
                  fontFamily: 'Optima',
                  color: Color(0xFF5C4632),
                  fontSize: 14)),
          const SizedBox(height: 4),
          Text(value,
              style: const TextStyle(
                  fontFamily: 'Optima',
                  color: Color(0xFF1F3D2B),
                  fontSize: 26,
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
            backgroundColor: const Color(0xFFC9A227),
            foregroundColor: const Color(0xFF1F3D2B),
            elevation: 0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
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
