// ReedHarbor - Dock tabs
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
        backgroundColor: const Color(0xFF0B1F3A),
        indicatorColor: const Color(0xFF1F6F8B),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return TextStyle(
            fontFamily: 'Gill Sans',
            fontSize: 12,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? const Color(0xFFF3E6C8) : const Color(0xFF7FDBDA),
          );
        }),
        onDestinationSelected: (index) {
          ref.read(navigationIndexProvider.notifier).state = index;
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.anchor_outlined, color: Color(0xFF7FDBDA)),
            selectedIcon: Icon(Icons.anchor, color: Color(0xFFF3E6C8)),
            label: 'Dock',
          ),
          NavigationDestination(
            icon: Icon(Icons.sailing_outlined, color: Color(0xFF7FDBDA)),
            selectedIcon: Icon(Icons.sailing, color: Color(0xFFF3E6C8)),
            label: 'Slips',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined, color: Color(0xFF7FDBDA)),
            selectedIcon: Icon(Icons.event_note, color: Color(0xFFF3E6C8)),
            label: 'Bookings',
          ),
          NavigationDestination(
            icon: Icon(Icons.badge_outlined, color: Color(0xFF7FDBDA)),
            selectedIcon: Icon(Icons.badge, color: Color(0xFFF3E6C8)),
            label: 'Skippers',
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
