// BeatBook - Demo Data Service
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
        name: 'Caliber 12',
        assetCode: 'PIECE-CAL-12',
        serialNumber: const drift.Value('ED-12345'),
        categoryId: 1,
        brand: const drift.Value('Meridian'),
        model: const drift.Value('4x8'),
        description: const drift.Value('Caliber, manual wind'),
        totalQuantity: const drift.Value(5),
        rentalPrice: const drift.Value(12.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(50.0),
        storageLocation: const drift.Value('Drawer A, tray 1'),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final sawId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Pocket 4',
        assetCode: 'PIECE-PKT-04',
        categoryId: 1,
        brand: const drift.Value('Lumen'),
        model: const drift.Value('lumen'),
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
        name: 'Wrist 7',
        assetCode: 'PIECE-WRS-07',
        categoryId: 3,
        brand: const drift.Value('Harbor'),
        model: const drift.Value('row 3'),
        description: const drift.Value('Chrono, column wheel'),
        totalQuantity: const drift.Value(3),
        rentalPrice: const drift.Value(25.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(100.0),
        storageLocation: const drift.Value('North bench'),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final mixerId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Chrono 19',
        assetCode: 'PIECE-CHR-19',
        categoryId: 2,
        brand: const drift.Value('Fieldnote'),
        description: const drift.Value('Pocket, second service'),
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
        name: 'Dress 3',
        assetCode: 'PIECE-DRS-03',
        categoryId: 2,
        brand: const drift.Value('Keel'),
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
        name: 'Field 8',
        assetCode: 'PIECE-FLD-08',
        categoryId: 4,
        brand: const drift.Value('Atlas'),
        model: const drift.Value('east'),
        description: const drift.Value('Field, fresh oil'),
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
        name: 'Minute 2',
        assetCode: 'PIECE-MIN-02',
        categoryId: 4,
        brand: const drift.Value('Vesper'),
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
        name: 'New Piece 15',
        assetCode: 'PIECE-NEW-15',
        categoryId: 6,
        brand: const drift.Value('Northline'),
        model: const drift.Value('manual'),
        description: const drift.Value('New piece, first wind'),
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
        name: 'Repeater 6',
        assetCode: 'PIECE-RPT-06',
        categoryId: 6,
        brand: const drift.Value('Meridian'),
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
        name: 'Tank 11',
        assetCode: 'PIECE-TNK-11',
        categoryId: 1,
        brand: const drift.Value('Atlas'),
        model: const drift.Value('Wristwatches'),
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
        name: 'Aviator 9',
        assetCode: 'PIECE-AVI-09',
        categoryId: 1,
        brand: const drift.Value('Keel'),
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
        name: 'Skeleton 21',
        assetCode: 'PIECE-SKL-21',
        categoryId: 2,
        brand: const drift.Value('Lumen'),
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
        name: 'Diver 5',
        assetCode: 'PIECE-DVR-05',
        categoryId: 1,
        brand: const drift.Value('Fieldnote'),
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
        name: 'Moon 14',
        assetCode: 'PIECE-MON-14',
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
        name: 'Pendant 1',
        assetCode: 'PIECE-PND-01',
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
        name: 'Tess Adler',
        phoneNumber: '+1 555-0101',
        email: const drift.Value('tess.adler@email.com'),
        address: const drift.Value('123 Oak Street, Springfield, IL 62701'),
        notes: const drift.Value('Bench wearer, prefers wristwatches'),
      ),
    );

    final sarahId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Ugo Marin',
        phoneNumber: '+1 555-0102',
        email: const drift.Value('ugo.marin@email.com'),
        address: const drift.Value('456 Maple Avenue, Springfield, IL 62702'),
      ),
    );

    final davidId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Vera Sol',
        phoneNumber: '+1 555-0103',
        address: const drift.Value('789 Pine Road, Springfield, IL 62703'),
        identificationReference: const drift.Value('DL-IL-123456'),
      ),
    );

    final emilyId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Wes Cho',
        phoneNumber: '+1 555-0104',
        email: const drift.Value('wes.cho@email.com'),
        address: const drift.Value('321 Elm Street, Springfield, IL 62704'),
      ),
    );

    final jamesId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Xena Park',
        phoneNumber: '+1 555-0105',
        email: const drift.Value('xena.park@email.com'),
        address: const drift.Value('654 Cedar Lane, Springfield, IL 62705'),
        notes: const drift.Value('Bench - often books several tickets'),
      ),
    );

    final lisaId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Yuri Berg',
        phoneNumber: '+1 555-0106',
        address: const drift.Value('987 Birch Drive, Springfield, IL 62706'),
      ),
    );

    final robertId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Zara Holm',
        phoneNumber: '+1 555-0107',
        email: const drift.Value('zara.holm@email.com'),
        address: const drift.Value('147 Walnut Court, Springfield, IL 62707'),
        identificationReference: const drift.Value('DL-IL-789012'),
      ),
    );

    final jennyId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Amos Reed',
        phoneNumber: '+1 555-0108',
        email: const drift.Value('amos.reed@email.com'),
        address: const drift.Value('258 Cherry Street, Springfield, IL 62708'),
      ),
    );

    // === ADD RENTAL ORDERS (10 tickets with various states) ===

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
        notes: const drift.Value('Ready to close - wearer called'),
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
        notes: const drift.Value('OVERDUE - Need to contact the wearer'),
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
      notes: const drift.Value('Closed in excellent condition'),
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

    // 7. Active rental - Pockets project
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
        notes: const drift.Value('Bench ticket - oils ready'),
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
        notes: const drift.Value('Wearer cancelled - the spring broke'),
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
        notes: const drift.Value('Bench discount applied'),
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
    final marker = File(p.join(directory.path, 'beatbook_keep_empty'));
    await marker.writeAsString('1');
    // Delete in reverse ticket of dependencies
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
