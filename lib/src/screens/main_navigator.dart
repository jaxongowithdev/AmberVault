// FernCrate - Shed tabs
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
      body: Column(
        children: [
          Material(
            color: const Color(0xFF1B4332),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
                child: Row(
                  children: [
                    for (var i = 0; i < 4; i++)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 3),
                          child: InkWell(
                            onTap: () {
                              ref.read(navigationIndexProvider.notifier).state =
                                  i;
                            },
                            borderRadius: BorderRadius.circular(18),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              decoration: BoxDecoration(
                                color: i == currentIndex
                                    ? const Color(0xFF95D5B2)
                                    : const Color(0xFF2D6A4F),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                const ['Shed', 'Plants', 'Holds', 'Growers'][i],
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Avenir Next',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: i == currentIndex
                                      ? const Color(0xFF1B4332)
                                      : const Color(0xFFF4F1E8),
                                ),
                              ),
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
