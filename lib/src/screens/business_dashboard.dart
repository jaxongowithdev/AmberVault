// QuiltBay - Dashboard Screen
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
          loading: () => const Text('QuiltBay'),
          error: (_, __) => const Text('QuiltBay'),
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
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF6B1D3A),
                borderRadius: BorderRadius.circular(28),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'QUILTBAY LOFT',
                    style: TextStyle(
                      fontFamily: 'Palatino',
                      letterSpacing: 2.4,
                      fontSize: 12,
                      color: Color(0xFFD4A017),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Blocks on the frame',
                    style: TextStyle(
                      fontFamily: 'Palatino',
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFFF6EFE4),
                      height: 1.05,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Blocks, quilters, and binds stay on this device.',
                    style: TextStyle(fontFamily: 'Palatino', fontSize: 15, color: Color(0xFFE2D3C0)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            equipmentAsync.when(
              data: (equipment) {
                final total = equipment.length;
                final ready = equipment.where((e) => e.status == RentalConstants.equipmentAvailable).length;
                final stitching = equipment.where((e) => e.status == RentalConstants.equipmentRented).length;
                final rest = equipment.where((e) => e.status == RentalConstants.equipmentMaintenance).length;
                return GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  childAspectRatio: 1.55,
                  children: [
                    _QuiltTile(label: 'Blocks', value: '$total', color: const Color(0xFF6B1D3A)),
                    _QuiltTile(label: 'Ready', value: '$ready', color: const Color(0xFF1F7A6B)),
                    _QuiltTile(label: 'Stitching', value: '$stitching', color: const Color(0xFFD4A017)),
                    _QuiltTile(label: 'Rest', value: '$rest', color: const Color(0xFF8A6A58)),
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
                    _QuiltRow(label: 'Open orders', value: '$active'),
                    _QuiltRow(label: 'Overdue', value: '$overdue'),
                  ],
                );
              },
              loading: () => const SizedBox.shrink(),
              error: (error, _) => Text('Error: $error'),
            ),
            const SizedBox(height: 16),
            _QuiltAction(
              key: const ValueKey('add_equipment_button'),
              label: 'Add Block',
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const EquipmentFormScreen())),
            ),
            _QuiltAction(
              key: const ValueKey('create_rental_button'),
              label: 'Open Order',
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateRentalScreen())),
            ),
            _QuiltAction(
              key: const ValueKey('add_customer_button'),
              label: 'Add Quilter',
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CustomerFormScreen())),
            ),
            _QuiltAction(
              key: const ValueKey('process_return_button'),
              label: 'Bind Block',
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RentalListView())),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuiltTile extends StatelessWidget {
  final String label;
  final String value;
  final Color color;
  const _QuiltTile({required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(24)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontFamily: 'Palatino', color: Color(0xFFF6EFE4), fontSize: 14)),
          const Spacer(),
          Text(value, style: const TextStyle(fontFamily: 'Palatino', color: Color(0xFFF6EFE4), fontSize: 28, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _QuiltRow extends StatelessWidget {
  final String label;
  final String value;
  const _QuiltRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE2D3C0)),
      ),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(fontFamily: 'Palatino', fontSize: 16))),
          Text(value, style: const TextStyle(fontFamily: 'Palatino', fontSize: 22, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

class _QuiltAction extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  const _QuiltAction({super.key, required this.label, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: SizedBox(
        width: double.infinity,
        child: FilledButton(
          onPressed: onPressed,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF1F7A6B),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
