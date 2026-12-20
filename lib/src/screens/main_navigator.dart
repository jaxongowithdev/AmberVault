// BrassBay - Bench rail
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
          const _BenchRail(),
          Expanded(
            child: Stack(
              children: [
                IndexedStack(
                  index: currentIndex,
                  children: screens,
                ),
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

class _BenchRail extends ConsumerWidget {
  const _BenchRail();

  static const _items = <(IconData, String)>[
    (Icons.handyman_outlined, 'Bench'),
    (Icons.music_note_outlined, 'Horns'),
    (Icons.confirmation_number_outlined, 'Tickets'),
    (Icons.groups_outlined, 'Players'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentIndex = ref.watch(navigationIndexProvider);
    return Material(
      color: const Color(0xFF0B1F3A),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: InkWell(
                      onTap: () {
                        ref.read(navigationIndexProvider.notifier).state = i;
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        decoration: BoxDecoration(
                          color: i == currentIndex
                              ? const Color(0xFFC9A227)
                              : const Color(0xFF12243C),
                          border: Border.all(
                            color: i == currentIndex
                                ? const Color(0xFFC9A227)
                                : const Color(0xFF2A4060),
                          ),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              _items[i].$1,
                              size: 16,
                              color: i == currentIndex
                                  ? const Color(0xFF0B1F3A)
                                  : const Color(0xFFF7F1E3),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              _items[i].$2,
                              style: TextStyle(
                                fontSize: 11,
                                fontFamily: 'Georgia',
                                fontWeight: FontWeight.w700,
                                color: i == currentIndex
                                    ? const Color(0xFF0B1F3A)
                                    : const Color(0xFFF7F1E3),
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
        ),
      ),
    );
  }
}
