// WickBook - Demo Data Cure
import 'dart:io';

import 'package:drift/drift.dart' as drift;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../database/rental_database.dart';
import '../utils/rental_constants.dart';

class DemoDataService {
  final RentalDatabase database;

  DemoDataService(this.database);

  Future<void> loadDemoData() async {
    // Check if data already exists
    final existingEquipment = await database.getAllEquipment();
    if (existingEquipment.isNotEmpty) {
      throw Exception('Database already has data. Clear it first.');
    }

    // === ADD EQUIPMENT (15 items) ===
    final drillId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Pillar 12',
        assetCode: 'WICK-PIL-12',
        serialNumber: const drift.Value('ED-12345'),
        categoryId: 1,
        brand: const drift.Value('Apiary'),
        model: const drift.Value('4x8'),
        description: const drift.Value('Pillar, soy blend'),
        totalQuantity: const drift.Value(5),
        rentalPrice: const drift.Value(12.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(50.0),
        storageLocation: const drift.Value('Shelf A, bin 1'),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final sawId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Taper 4',
        assetCode: 'WICK-TAP-04',
        categoryId: 1,
        brand: const drift.Value('Meadow'),
        model: const drift.Value('meadow'),
        totalQuantity: const drift.Value(4),
        rentalPrice: const drift.Value(15.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(60.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final washerId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Votive 7',
        assetCode: 'WICK-VOT-07',
        categoryId: 3,
        brand: const drift.Value('Hearth'),
        model: const drift.Value('row 3'),
        description: const drift.Value('Votive, cotton wick'),
        totalQuantity: const drift.Value(3),
        rentalPrice: const drift.Value(25.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(100.0),
        storageLocation: const drift.Value('North rack'),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final mixerId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Jar 19',
        assetCode: 'WICK-JAR-19',
        categoryId: 2,
        brand: const drift.Value('Cedar'),
        description: const drift.Value('Taper, second dip'),
        totalQuantity: const drift.Value(2),
        rentalPrice: const drift.Value(45.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(200.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final ladderId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Beeswax 3',
        assetCode: 'WICK-BEE-03',
        categoryId: 2,
        brand: const drift.Value('Citrus'),
        totalQuantity: const drift.Value(6),
        rentalPrice: const drift.Value(10.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(40.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final mowerId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Tea Light 8',
        assetCode: 'WICK-TEA-08',
        categoryId: 4,
        brand: const drift.Value('Smoke'),
        model: const drift.Value('east'),
        description: const drift.Value('Tea light, fresh pour'),
        totalQuantity: const drift.Value(4),
        rentalPrice: const drift.Value(30.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(75.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Mini 2',
        assetCode: 'WICK-MIN-02',
        categoryId: 4,
        brand: const drift.Value('Linen'),
        totalQuantity: const drift.Value(5),
        rentalPrice: const drift.Value(20.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(50.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final speakerId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'New Candle 15',
        assetCode: 'WICK-NEW-15',
        categoryId: 6,
        brand: const drift.Value('Amber'),
        model: const drift.Value('soy'),
        description: const drift.Value('New candle, first pour'),
        totalQuantity: const drift.Value(6),
        rentalPrice: const drift.Value(20.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(150.0),
        condition: const drift.Value(RentalConstants.conditionNew),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final projectorId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Column 6',
        assetCode: 'WICK-COL-06',
        categoryId: 6,
        brand: const drift.Value('Apiary'),
        totalQuantity: const drift.Value(3),
        rentalPrice: const drift.Value(50.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(300.0),
        condition: const drift.Value(RentalConstants.conditionNew),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final generatorId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Float 11',
        assetCode: 'WICK-FLT-11',
        categoryId: 1,
        brand: const drift.Value('Smoke'),
        model: const drift.Value('Pillars'),
        totalQuantity: const drift.Value(3),
        rentalPrice: const drift.Value(55.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(250.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Scent 9',
        assetCode: 'WICK-SNT-09',
        categoryId: 1,
        brand: const drift.Value('Citrus'),
        totalQuantity: const drift.Value(4),
        rentalPrice: const drift.Value(10.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(40.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final tileCutterId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Molded 21',
        assetCode: 'WICK-MLD-21',
        categoryId: 2,
        brand: const drift.Value('Meadow'),
        totalQuantity: const drift.Value(2),
        rentalPrice: const drift.Value(35.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(120.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Dip 5',
        assetCode: 'WICK-DIP-05',
        categoryId: 1,
        brand: const drift.Value('Cedar'),
        totalQuantity: const drift.Value(3),
        rentalPrice: const drift.Value(28.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(100.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final wheelbarrowId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Altar 14',
        assetCode: 'WICK-ALT-14',
        categoryId: 2,
        totalQuantity: const drift.Value(8),
        rentalPrice: const drift.Value(5.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(20.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final scaffoldId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Sample 1',
        assetCode: 'WICK-SMP-01',
        categoryId: 2,
        totalQuantity: const drift.Value(2),
        rentalPrice: const drift.Value(80.0),
        pricingUnit: const drift.Value(RentalConstants.unitWeek),
        depositAmount: const drift.Value(300.0),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    // === ADD CUSTOMERS (8 customers) ===
    final michaelId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Belle Ito',
        phoneNumber: '+1 555-0101',
        email: const drift.Value('belle.ito@email.com'),
        address: const drift.Value('123 Oak Street, Springfield, IL 62701'),
        notes: const drift.Value('Shelf host, prefers pillars'),
      ),
    );

    final sarahId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Cass Ng',
        phoneNumber: '+1 555-0102',
        email: const drift.Value('cass.ng@email.com'),
        address: const drift.Value('456 Maple Avenue, Springfield, IL 62702'),
      ),
    );

    final davidId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Eden Cho',
        phoneNumber: '+1 555-0103',
        address: const drift.Value('789 Pine Road, Springfield, IL 62703'),
        identificationReference: const drift.Value('DL-IL-123456'),
      ),
    );

    final emilyId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Gale Moss',
        phoneNumber: '+1 555-0104',
        email: const drift.Value('gale.moss@email.com'),
        address: const drift.Value('321 Elm Street, Springfield, IL 62704'),
      ),
    );

    final jamesId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Hiro Abe',
        phoneNumber: '+1 555-0105',
        email: const drift.Value('hiro.abe@email.com'),
        address: const drift.Value('654 Cedar Lane, Springfield, IL 62705'),
        notes: const drift.Value('Shelf - often books several pours'),
      ),
    );

    final lisaId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Inez Park',
        phoneNumber: '+1 555-0106',
        address: const drift.Value('987 Birch Drive, Springfield, IL 62706'),
      ),
    );

    final robertId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Jules Berg',
        phoneNumber: '+1 555-0107',
        email: const drift.Value('jules.berg@email.com'),
        address: const drift.Value('147 Walnut Court, Springfield, IL 62707'),
        identificationReference: const drift.Value('DL-IL-789012'),
      ),
    );

    final jennyId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Noel Kim',
        phoneNumber: '+1 555-0108',
        email: const drift.Value('noel.kim@email.com'),
        address: const drift.Value('258 Cherry Street, Springfield, IL 62708'),
      ),
    );

    // === ADD RENTAL ORDERS (10 pours with various states) ===

    // 1. Active rental - Multi-item, ready to return
    final order1Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00001',
        customerId: michaelId,
        startDate: DateTime.now().subtract(const Duration(days: 3)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 1)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(96.0),
        totalDeposit: const drift.Value(200.0),
        notes: const drift.Value('Ready to trim - host called'),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order1Id,
      equipmentId: drillId,
      quantity: const drift.Value(2),
      rentalPriceSnapshot: 12.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 50.0,
    ));

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order1Id,
      equipmentId: sawId,
      quantity: const drift.Value(1),
      rentalPriceSnapshot: 15.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 60.0,
    ));

    await database.addHandoverRecord(HandoverRecordsCompanion.insert(
      rentalOrderId: order1Id,
      handoverDate: DateTime.now().subtract(const Duration(days: 3)),
      condition: RentalConstants.conditionGood,
    ));

    // 2. Active rental - Partial return scenario
    final order2Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00002',
        customerId: jamesId,
        startDate: DateTime.now().subtract(const Duration(days: 5)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 2)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(220.0),
        totalDeposit: const drift.Value(300.0),
      ),
    );

    final order2Item1Id = await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order2Id,
      equipmentId: ladderId,
      quantity: const drift.Value(3),
      returnedQuantity: const drift.Value(1), // Already returned 1
      rentalPriceSnapshot: 10.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 40.0,
    ));

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order2Id,
      equipmentId: mowerId,
      quantity: const drift.Value(2),
      rentalPriceSnapshot: 30.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 75.0,
    ));

    // Add return record for the 1 ladder already returned
    await database.addReturnRecord(ReturnRecordsCompanion.insert(
      rentalOrderId: order2Id,
      rentalItemId: order2Item1Id,
      returnedQuantity: 1,
      returnDate: DateTime.now().subtract(const Duration(days: 2)),
      condition: RentalConstants.conditionGood,
    ));

    // 3. Overdue rental
    final order3Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00003',
        customerId: sarahId,
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        expectedReturnDate: DateTime.now().subtract(const Duration(days: 2)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(175.0),
        totalDeposit: const drift.Value(200.0),
        notes: const drift.Value('OVERDUE - Need to contact the host'),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order3Id,
      equipmentId: washerId,
      quantity: const drift.Value(1),
      rentalPriceSnapshot: 25.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 100.0,
    ));

    // 4. Confirmed rental - Future
    final order4Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00004',
        customerId: emilyId,
        startDate: DateTime.now().add(const Duration(days: 3)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 10)),
        status: const drift.Value(RentalConstants.statusConfirmed),
        estimatedRentalCharge: const drift.Value(350.0),
        totalDeposit: const drift.Value(500.0),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order4Id,
      equipmentId: projectorId,
      quantity: const drift.Value(1),
      rentalPriceSnapshot: 50.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 300.0,
    ));

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order4Id,
      equipmentId: speakerId,
      quantity: const drift.Value(2),
      rentalPriceSnapshot: 20.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 150.0,
    ));

    // 5. Returned rental - Complete
    final order5Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00005',
        customerId: davidId,
        startDate: DateTime.now().subtract(const Duration(days: 15)),
        expectedReturnDate: DateTime.now().subtract(const Duration(days: 8)),
        status: const drift.Value(RentalConstants.statusReturned),
        estimatedRentalCharge: const drift.Value(315.0),
        totalDeposit: const drift.Value(200.0),
      ),
    );

    final order5ItemId = await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order5Id,
      equipmentId: mixerId,
      quantity: const drift.Value(1),
      returnedQuantity: const drift.Value(1),
      rentalPriceSnapshot: 45.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 200.0,
    ));

    await database.addReturnRecord(ReturnRecordsCompanion.insert(
      rentalOrderId: order5Id,
      rentalItemId: order5ItemId,
      returnedQuantity: 1,
      returnDate: DateTime.now().subtract(const Duration(days: 8)),
      condition: RentalConstants.conditionGood,
      notes: const drift.Value('Trimmed in excellent condition'),
    ));

    // 6. Active rental - Single item
    final order6Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00006',
        customerId: lisaId,
        startDate: DateTime.now().subtract(const Duration(days: 1)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 6)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(385.0),
        totalDeposit: const drift.Value(300.0),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order6Id,
      equipmentId: generatorId,
      quantity: const drift.Value(1),
      rentalPriceSnapshot: 55.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 250.0,
    ));

    // 7. Active rental - Tapers project
    final order7Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00007',
        customerId: robertId,
        startDate: DateTime.now().subtract(const Duration(days: 4)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 3)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(245.0),
        totalDeposit: const drift.Value(360.0),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order7Id,
      equipmentId: tileCutterId,
      quantity: const drift.Value(1),
      rentalPriceSnapshot: 35.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 120.0,
    ));

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order7Id,
      equipmentId: wheelbarrowId,
      quantity: const drift.Value(3),
      rentalPriceSnapshot: 5.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 20.0,
    ));

    // 8. Confirmed - Weekend event
    final order8Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00008',
        customerId: jennyId,
        startDate: DateTime.now().add(const Duration(days: 5)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 7)),
        status: const drift.Value(RentalConstants.statusConfirmed),
        estimatedRentalCharge: const drift.Value(80.0),
        totalDeposit: const drift.Value(300.0),
        notes: const drift.Value('Shelf pour - wicks ready'),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order8Id,
      equipmentId: speakerId,
      quantity: const drift.Value(2),
      rentalPriceSnapshot: 20.0,
      pricingUnitSnapshot: RentalConstants.unitDay,
      depositSnapshot: 150.0,
    ));

    // 9. Cancelled rental
    await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00009',
        customerId: michaelId,
        startDate: DateTime.now().add(const Duration(days: 10)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 15)),
        status: const drift.Value(RentalConstants.statusCancelled),
        estimatedRentalCharge: const drift.Value(160.0),
        totalDeposit: const drift.Value(240.0),
        notes: const drift.Value('Host cancelled - the scent was off'),
      ),
    );

    // 10. Active - Weekly scaffold rental
    final order10Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'RK-00010',
        customerId: jamesId,
        startDate: DateTime.now().subtract(const Duration(days: 6)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 8)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(160.0),
        totalDeposit: const drift.Value(300.0),
        discount: const drift.Value(20.0),
        notes: const drift.Value('Shelf discount applied'),
      ),
    );

    await database.addRentalItem(RentalItemsCompanion.insert(
      rentalOrderId: order10Id,
      equipmentId: scaffoldId,
      quantity: const drift.Value(2),
      rentalPriceSnapshot: 80.0,
      pricingUnitSnapshot: RentalConstants.unitWeek,
      depositSnapshot: 300.0,
    ));

    // === ADD FINANCIAL TRANSACTIONS ===
    // Transactions for active rentals
    await database.addTransaction(FinancialTransactionsCompanion.insert(
      rentalOrderId: order1Id,
      transactionType: RentalConstants.transactionDepositReceived,
      amount: 200.0,
      transactionDate: DateTime.now().subtract(const Duration(days: 3)),
      paymentMethod: const drift.Value(RentalConstants.paymentCash),
    ));

    await database.addTransaction(FinancialTransactionsCompanion.insert(
      rentalOrderId: order2Id,
      transactionType: RentalConstants.transactionDepositReceived,
      amount: 300.0,
      transactionDate: DateTime.now().subtract(const Duration(days: 5)),
      paymentMethod: const drift.Value(RentalConstants.paymentCard),
    ));

    // Transactions for returned rental
    await database.addTransaction(FinancialTransactionsCompanion.insert(
      rentalOrderId: order5Id,
      transactionType: RentalConstants.transactionDepositReceived,
      amount: 200.0,
      transactionDate: DateTime.now().subtract(const Duration(days: 15)),
      paymentMethod: const drift.Value(RentalConstants.paymentCard),
    ));

    await database.addTransaction(FinancialTransactionsCompanion.insert(
      rentalOrderId: order5Id,
      transactionType: RentalConstants.transactionPaymentReceived,
      amount: 315.0,
      transactionDate: DateTime.now().subtract(const Duration(days: 8)),
      paymentMethod: const drift.Value(RentalConstants.paymentCard),
    ));

    await database.addTransaction(FinancialTransactionsCompanion.insert(
      rentalOrderId: order5Id,
      transactionType: RentalConstants.transactionDepositRefunded,
      amount: 200.0,
      transactionDate: DateTime.now().subtract(const Duration(days: 8)),
      paymentMethod: const drift.Value(RentalConstants.paymentCard),
    ));
  }

  Future<void> clearAllData() async {
    final directory = await getApplicationDocumentsDirectory();
    final marker = File(p.join(directory.path, 'wickbook_keep_empty'));
    await marker.writeAsString('1');
    // Delete in reverse pour of dependencies
    await (database.delete(database.financialTransactions)..where((tbl) => tbl.id.isNotNull())).go();
    await (database.delete(database.returnRecords)..where((tbl) => tbl.id.isNotNull())).go();
    await (database.delete(database.handoverRecords)..where((tbl) => tbl.id.isNotNull())).go();
    await (database.delete(database.rentalItems)..where((tbl) => tbl.id.isNotNull())).go();
    await (database.delete(database.rentalOrders)..where((tbl) => tbl.id.isNotNull())).go();
    await (database.delete(database.customers)..where((tbl) => tbl.id.isNotNull())).go();
    await (database.delete(database.equipment)..where((tbl) => tbl.id.isNotNull())).go();
    // Don't delete categories or settings
  }
}
