// LinenPress - Press tabs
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
        backgroundColor: const Color(0xFF1F3A5F),
        indicatorColor: const Color(0xFFC4A574),
        surfaceTintColor: Colors.transparent,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'American Typewriter',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? const Color(0xFFF7F3EA) : const Color(0xFFEFE6D6),
          );
        }),
        onDestinationSelected: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined, color: Color(0xFFEFE6D6)),
            selectedIcon: Icon(Icons.inventory_2, color: Color(0xFF1F3A5F)),
            label: 'Press',
          ),
          NavigationDestination(
            icon: Icon(Icons.view_agenda_outlined, color: Color(0xFFEFE6D6)),
            selectedIcon: Icon(Icons.view_agenda, color: Color(0xFF1F3A5F)),
            label: 'Bolts',
          ),
          NavigationDestination(
            icon: Icon(Icons.assignment_outlined, color: Color(0xFFEFE6D6)),
            selectedIcon: Icon(Icons.assignment, color: Color(0xFF1F3A5F)),
            label: 'Loans',
          ),
          NavigationDestination(
            icon: Icon(Icons.content_cut_outlined, color: Color(0xFFEFE6D6)),
            selectedIcon: Icon(Icons.content_cut, color: Color(0xFF1F3A5F)),
            label: 'Tailors',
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
