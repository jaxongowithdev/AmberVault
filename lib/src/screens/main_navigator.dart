// ClayNest - Nest tabs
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
      bottomNavigationBar: NavigationBar(
        selectedIndex: currentIndex,
        backgroundColor: const Color(0xFF2C3338),
        indicatorColor: const Color(0xFFC45C26),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Hoefler Text',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? const Color(0xFFF7F1EA) : const Color(0xFFE8D5C4),
          );
        }),
        onDestinationSelected: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.cottage_outlined, color: Color(0xFFE8D5C4)),
            selectedIcon: Icon(Icons.cottage, color: Colors.white),
            label: 'Nest',
          ),
          NavigationDestination(
            icon: Icon(Icons.hexagon_outlined, color: Color(0xFFE8D5C4)),
            selectedIcon: Icon(Icons.hexagon, color: Colors.white),
            label: 'Bodies',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined, color: Color(0xFFE8D5C4)),
            selectedIcon: Icon(Icons.receipt_long, color: Colors.white),
            label: 'Loans',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline, color: Color(0xFFE8D5C4)),
            selectedIcon: Icon(Icons.person, color: Colors.white),
            label: 'Potters',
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
