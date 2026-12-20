// EmberKiln - Hearth rail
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
      bottomNavigationBar: NavigationBarTheme(
        data: NavigationBarThemeData(
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            final selected = states.contains(WidgetState.selected);
            return TextStyle(
              fontFamily: 'Georgia',
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : const Color(0xFFF4E4D4),
            );
          }),
        ),
        child: NavigationBar(
          selectedIndex: currentIndex,
          backgroundColor: const Color(0xFF1C1917),
          indicatorColor: const Color(0xFFC2410C),
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          onDestinationSelected: (index) {
            ref.read(navigationIndexProvider.notifier).state = index;
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.local_fire_department_outlined,
                  color: Color(0xFFF4E4D4)),
              selectedIcon:
                  Icon(Icons.local_fire_department, color: Colors.white),
              label: 'Hearth',
            ),
            NavigationDestination(
              icon: Icon(Icons.soup_kitchen_outlined, color: Color(0xFFF4E4D4)),
              selectedIcon: Icon(Icons.soup_kitchen, color: Colors.white),
              label: 'Ware',
            ),
            NavigationDestination(
              icon: Icon(Icons.whatshot_outlined, color: Color(0xFFF4E4D4)),
              selectedIcon: Icon(Icons.whatshot, color: Colors.white),
              label: 'Firings',
            ),
            NavigationDestination(
              icon: Icon(Icons.groups_outlined, color: Color(0xFFF4E4D4)),
              selectedIcon: Icon(Icons.groups, color: Colors.white),
              label: 'Potters',
            ),
          ],
        ),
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
