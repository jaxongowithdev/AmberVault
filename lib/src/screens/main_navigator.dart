// PollenDesk - Yard rail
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
    const labels = ['Yard', 'Hives', 'Loans', 'Keepers'];
    const icons = [
      Icons.yard_outlined,
      Icons.hive_outlined,
      Icons.assignment_outlined,
      Icons.groups_outlined,
    ];

    return Scaffold(
      body: Row(
        children: [
          Material(
            color: const Color(0xFF1C1914),
            child: SafeArea(
              right: false,
              child: SizedBox(
                width: 68,
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    for (var i = 0; i < labels.length; i++)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 6),
                        child: InkWell(
                          onTap: () {
                            ref.read(navigationIndexProvider.notifier).state =
                                i;
                          },
                          borderRadius: BorderRadius.circular(16),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              color: i == currentIndex
                                  ? const Color(0xFFE0A100)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                Icon(
                                  icons[i],
                                  size: 22,
                                  color: i == currentIndex
                                      ? const Color(0xFF1C1914)
                                      : const Color(0xFFF2C14E),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  labels[i],
                                  style: TextStyle(
                                    fontFamily: 'Futura',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: i == currentIndex
                                        ? const Color(0xFF1C1914)
                                        : const Color(0xFFFFF6E4),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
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
