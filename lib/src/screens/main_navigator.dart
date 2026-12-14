// ShuttleBay - Shed dock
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
          IndexedStack(
            index: currentIndex,
            children: screens,
          ),
          const _ShotTour(),
        ],
      ),
      bottomNavigationBar: _YardDock(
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

class _YardDock extends StatelessWidget {
  const _YardDock({
    required this.currentIndex,
    required this.onSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onSelected;

  static const _items = <(IconData, IconData, String)>[
    (Icons.layers_outlined, Icons.layers, 'Shed'),
    (Icons.view_week_outlined, Icons.view_week, 'Warps'),
    (Icons.linear_scale, Icons.linear_scale, 'Runs'),
    (Icons.person_outline, Icons.person, 'Weavers'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF243056),
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
      child: Row(
        children: [
          for (var i = 0; i < _items.length; i++)
            Expanded(
              child: InkWell(
                onTap: () => onSelected(i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      i == currentIndex ? _items[i].$2 : _items[i].$1,
                      size: 20,
                      color: i == currentIndex ? const Color(0xFFB55233) : const Color(0xFFFBF8F3),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _items[i].$3,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: i == currentIndex ? const Color(0xFFB55233) : const Color(0xFFFBF8F3),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
