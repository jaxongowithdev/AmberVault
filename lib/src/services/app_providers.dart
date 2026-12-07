// RentKit - Riverpod Providers
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../database/rental_database.dart';

// Database Provider (singleton)
final databaseProvider = Provider<RentalDatabase>((ref) {
  final database = RentalDatabase();
  ref.onDispose(() => database.close());
  return database;
});

// Settings Provider
final settingsProvider = StreamProvider<AppSetting>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.appSettings).watchSingle();
});

// Equipment List Provider
final equipmentListProvider = StreamProvider<List<EquipmentData>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.equipment).watch();
});

// Equipment Categories Provider
final categoriesProvider = StreamProvider<List<EquipmentCategory>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.equipmentCategories).watch();
});

// Customers List Provider
final customersListProvider = StreamProvider<List<Customer>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.customers).watch();
});

// Rental Orders Provider
final rentalOrdersProvider = StreamProvider<List<RentalOrder>>((ref) {
  final database = ref.watch(databaseProvider);
  return database.select(database.rentalOrders).watch();
});

// Selected Equipment Provider (for details screen)
final selectedEquipmentProvider = StateProvider<int?>((ref) => null);

// Selected Customer Provider
final selectedCustomerProvider = StateProvider<int?>((ref) => null);

// Selected Rental Provider
final selectedRentalProvider = StateProvider<int?>((ref) => null);

// Navigation Index Provider
final navigationIndexProvider = StateProvider<int>((ref) => 0);
