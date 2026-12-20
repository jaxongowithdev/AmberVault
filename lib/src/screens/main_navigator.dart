// QuiltBay - Loft chips
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/app_providers.dart';
import 'business_dashboard.dart';
import 'equipment_catalog.dart';
import 'rental_list_view.dart';
import 'customer_directory.dart';

class MainNavigator extends ConsumerWidget {
  const MainNavigator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);
    final screens = [
      const BusinessDashboard(),
      const EquipmentCatalog(),
      const RentalListView(),
      const CustomerDirectory(),
    ];

    return Scaffold(
      body: Stack(
        children: [
          IndexedStack(index: currentIndex, children: screens),
          const _ShotTour(),
        ],
      ),
      bottomNavigationBar: _LoftChips(
        currentIndex: currentIndex,
        onSelected: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
      ),
    );
  }
}

class _ShotTour extends ConsumerStatefulWidget {
  const _ShotTour();

  @override
  ConsumerState<_ShotTour> createState() => _ShotTourState();
}

class _ShotTourState extends ConsumerState<_ShotTour> {
  static const bool _enabled = bool.fromEnvironment('SHOTS');

  @override
  void initState() {
    super.initState();
    if (!_enabled) return;
    const steps = <int>[1, 2, 3, 0];
    for (var i = 0; i < steps.length; i++) {
      final index = steps[i];
      Future<void>.delayed(Duration(seconds: 4 + (i * 3)), () {
        if (!mounted) return;
        ref.read(navigationIndexProvider.notifier).state = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class _LoftChips extends StatelessWidget {
  const _LoftChips({required this.currentIndex, required this.onSelected});

  final int currentIndex;
  final ValueChanged<int> onSelected;

  static const _items = <(IconData, String)>[
    (Icons.cottage_outlined, 'Loft'),
    (Icons.grid_view_rounded, 'Blocks'),
    (Icons.assignment_outlined, 'Orders'),
    (Icons.diversity_3_outlined, 'Quilters'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF6EFE4),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 16),
      child: Row(
        children: [
          for (var i = 0; i < _items.length; i++)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: InkWell(
                  onTap: () => onSelected(i),
                  borderRadius: BorderRadius.circular(28),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: i == currentIndex ? const Color(0xFF6B1D3A) : const Color(0xFFFFFBF6),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: const Color(0xFFE2D3C0)),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          _items[i].$1,
                          size: 18,
                          color: i == currentIndex ? const Color(0xFFF6EFE4) : const Color(0xFF1F7A6B),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _items[i].$2,
                          style: TextStyle(
                            fontSize: 11,
                            fontFamily: 'Palatino',
                            fontWeight: FontWeight.w700,
                            color: i == currentIndex ? const Color(0xFFF6EFE4) : const Color(0xFF6B1D3A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
