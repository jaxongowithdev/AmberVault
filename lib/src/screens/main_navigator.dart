// InkHarbor - Floor tabs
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
        backgroundColor: const Color(0xFF1A1A1A),
        indicatorColor: const Color(0xFFC23B22),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'American Typewriter',
            fontSize: 12,
            color: selected ? Colors.white : const Color(0xFFD8CBB4),
          );
        }),
        onDestinationSelected: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.print_outlined, color: Color(0xFFD8CBB4)),
            selectedIcon: Icon(Icons.print, color: Colors.white),
            label: 'Floor',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_on_outlined, color: Color(0xFFD8CBB4)),
            selectedIcon: Icon(Icons.grid_on, color: Colors.white),
            label: 'Plates',
          ),
          NavigationDestination(
            icon: Icon(Icons.article_outlined, color: Color(0xFFD8CBB4)),
            selectedIcon: Icon(Icons.article, color: Colors.white),
            label: 'Jobs',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline, color: Color(0xFFD8CBB4)),
            selectedIcon: Icon(Icons.people, color: Colors.white),
            label: 'Clients',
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
