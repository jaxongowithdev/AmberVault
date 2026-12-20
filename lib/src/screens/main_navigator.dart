// CaskLane - Yard rail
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
      body: Row(
        children: [
          Material(
            color: const Color(0xFF5C3317),
            child: SafeArea(
              right: false,
              child: NavigationRail(
                backgroundColor: const Color(0xFF5C3317),
                selectedIndex: currentIndex,
                onDestinationSelected: (index) {
                  ref.read(navigationIndexProvider.notifier).state = index;
                },
                labelType: NavigationRailLabelType.all,
                selectedIconTheme: const IconThemeData(color: Color(0xFFF6EBD8)),
                unselectedIconTheme:
                    const IconThemeData(color: Color(0xFFC47B2B)),
                selectedLabelTextStyle: const TextStyle(
                  fontFamily: 'Palatino',
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFFF6EBD8),
                ),
                unselectedLabelTextStyle: const TextStyle(
                  fontFamily: 'Palatino',
                  fontSize: 12,
                  color: Color(0xFFC47B2B),
                ),
                indicatorColor: const Color(0xFF6B2D3C),
                destinations: const [
                  NavigationRailDestination(
                    icon: Icon(Icons.warehouse_outlined),
                    selectedIcon: Icon(Icons.warehouse),
                    label: Text('Yard'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.inventory_2_outlined),
                    selectedIcon: Icon(Icons.inventory_2),
                    label: Text('Casks'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.assignment_outlined),
                    selectedIcon: Icon(Icons.assignment),
                    label: Text('Loans'),
                  ),
                  NavigationRailDestination(
                    icon: Icon(Icons.storefront_outlined),
                    selectedIcon: Icon(Icons.storefront),
                    label: Text('Cellars'),
                  ),
                ],
              ),
            ),
          ),
          const VerticalDivider(width: 1, color: Color(0xFF8A4B22)),
          Expanded(
            child: Stack(
              children: [
                IndexedStack(index: currentIndex, children: screens),
                const _ShotTour(),
              ],
            ),
          ),
        ],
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
