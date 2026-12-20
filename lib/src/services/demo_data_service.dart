// SeedVault - Demo Data Rest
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
        name: 'Oak Tomato Packet',
        assetCode: 'SDV-OHI-24',
        serialNumber: const drift.Value('ED-12345'),
        categoryId: 1,
        brand: const drift.Value('Oak Vault'),
        model: const drift.Value('4x8'),
        description: const drift.Value('Tomato, vault sample'),
        totalQuantity: const drift.Value(5),
        rentalPrice: const drift.Value(12.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(50.0),
        storageLocation: const drift.Value('Vault A, bin 1'),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final sawId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Cedar Bean Packet',
        assetCode: 'SDV-LOG-18',
        categoryId: 1,
        brand: const drift.Value('Packet House'),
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
        name: 'Indigo Herb Packet',
        assetCode: 'SDV-NIN-08',
        categoryId: 3,
        brand: const drift.Value('Flower House'),
        model: const drift.Value('row 3'),
        description: const drift.Value('Herb, vault sample'),
        totalQuantity: const drift.Value(3),
        rentalPrice: const drift.Value(25.0),
        pricingUnit: const drift.Value(RentalConstants.unitDay),
        depositAmount: const drift.Value(100.0),
        storageLocation: const drift.Value('North wall peg'),
        condition: const drift.Value(RentalConstants.conditionGood),
        status: const drift.Value(RentalConstants.equipmentAvailable),
      ),
    );

    final mixerId = await database.addEquipment(
      EquipmentCompanion.insert(
        name: 'Bay Flower Bundle',
        assetCode: 'SDV-SAW-04',
        categoryId: 2,
        brand: const drift.Value('Sow Co'),
        description: const drift.Value('Flower, second sow'),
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
        name: 'North Grain Pack',
        assetCode: 'SDV-GOS-06',
        categoryId: 2,
        brand: const drift.Value('Grain Mill'),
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
        name: 'Empty Bin 4',
        assetCode: 'SDV-VER-39',
        categoryId: 4,
        brand: const drift.Value('Vermillion'),
        model: const drift.Value('east'),
        description: const drift.Value('Flower, fresh sow'),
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
        name: 'Maple Cover Crate',
        assetCode: 'SDV-BAC-70',
        categoryId: 4,
        brand: const drift.Value('Cover Co'),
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
        name: 'Maple Tomato Packet',
        assetCode: 'SDV-NEW-15',
        categoryId: 6,
        brand: const drift.Value('Packet House'),
        model: const drift.Value('loft'),
        description: const drift.Value('New tomato, first hold'),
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
        name: 'Apple Bean Packet',
        assetCode: 'SDV-STA-36',
        categoryId: 6,
        brand: const drift.Value('Oak Vault'),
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
        name: 'Port Herb Packet',
        assetCode: 'SDV-OHI-42',
        categoryId: 1,
        brand: const drift.Value('Vermillion'),
        model: const drift.Value('Tomato'),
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
        name: 'Lager Flower Bundle',
        assetCode: 'SDV-RAI-12',
        categoryId: 1,
        brand: const drift.Value('Grain Mill'),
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
        name: 'Gin Grain Pack',
        assetCode: 'SDV-PIN-03',
        categoryId: 2,
        brand: const drift.Value('Packet House'),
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
        name: 'Walnut Tomato Packet',
        assetCode: 'SDV-BEA-20',
        categoryId: 1,
        brand: const drift.Value('Sow Co'),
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
        name: 'Mead Herb Packet',
        assetCode: 'SDV-BLK-06',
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
        name: 'New Packet Board',
        assetCode: 'SDV-SAS-83',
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
        name: 'Mara Packet',
        phoneNumber: '+1 555-0101',
        email: const drift.Value('mara.packet@email.com'),
        address: const drift.Value('123 Oak Street, Springfield, IL 62701'),
        notes: const drift.Value('Vault sower, prefers tomato packets'),
      ),
    );

    final sarahId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Pax Flower',
        phoneNumber: '+1 555-0102',
        email: const drift.Value('pax.flower@email.com'),
        address: const drift.Value('456 Maple Avenue, Springfield, IL 62702'),
      ),
    );

    final davidId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Sable Grain',
        phoneNumber: '+1 555-0103',
        address: const drift.Value('789 Pine Road, Springfield, IL 62703'),
        identificationReference: const drift.Value('DL-IL-123456'),
      ),
    );

    final emilyId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Nia Cover',
        phoneNumber: '+1 555-0104',
        email: const drift.Value('nia.cover@email.com'),
        address: const drift.Value('321 Elm Street, Springfield, IL 62704'),
      ),
    );

    final jamesId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Ned Sow',
        phoneNumber: '+1 555-0105',
        email: const drift.Value('ned.sow@email.com'),
        address: const drift.Value('654 Cedar Lane, Springfield, IL 62705'),
        notes: const drift.Value('Vault - often books several holds'),
      ),
    );

    final lisaId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Sky Seed',
        phoneNumber: '+1 555-0106',
        address: const drift.Value('987 Birch Drive, Springfield, IL 62706'),
      ),
    );

    final robertId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Bo Seed',
        phoneNumber: '+1 555-0107',
        email: const drift.Value('bo.seed@email.com'),
        address: const drift.Value('147 Walnut Court, Springfield, IL 62707'),
        identificationReference: const drift.Value('DL-IL-789012'),
      ),
    );

    final jennyId = await database.addCustomer(
      CustomersCompanion.insert(
        name: 'Ivy Vault',
        phoneNumber: '+1 555-0108',
        email: const drift.Value('ivy.vault@email.com'),
        address: const drift.Value('258 Cherry Street, Springfield, IL 62708'),
      ),
    );

    // === ADD RENTAL ORDERS (10 orders with various states) ===

    // 1. Active rental - Multi-item, ready to return
    final order1Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'SV-00001',
        customerId: michaelId,
        startDate: DateTime.now().subtract(const Duration(days: 3)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 1)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(96.0),
        totalDeposit: const drift.Value(200.0),
        notes: const drift.Value('Ready to return - sower called'),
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
        orderNumber: 'SV-00002',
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
        orderNumber: 'SV-00003',
        customerId: sarahId,
        startDate: DateTime.now().subtract(const Duration(days: 10)),
        expectedReturnDate: DateTime.now().subtract(const Duration(days: 2)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(175.0),
        totalDeposit: const drift.Value(200.0),
        notes: const drift.Value('OVERDUE - Need to contact the sower'),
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
        orderNumber: 'SV-00004',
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
        orderNumber: 'SV-00005',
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
      notes: const drift.Value('Bound, excellent condition'),
    ));

    // 6. Active rental - Single item
    final order6Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'SV-00006',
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

    // 7. Active rental - Borders project
    final order7Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'SV-00007',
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
        orderNumber: 'SV-00008',
        customerId: jennyId,
        startDate: DateTime.now().add(const Duration(days: 5)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 7)),
        status: const drift.Value(RentalConstants.statusConfirmed),
        estimatedRentalCharge: const drift.Value(80.0),
        totalDeposit: const drift.Value(300.0),
        notes: const drift.Value('Vault hold - packets ready'),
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
        orderNumber: 'SV-00009',
        customerId: michaelId,
        startDate: DateTime.now().add(const Duration(days: 10)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 15)),
        status: const drift.Value(RentalConstants.statusCancelled),
        estimatedRentalCharge: const drift.Value(160.0),
        totalDeposit: const drift.Value(240.0),
        notes: const drift.Value('Sower cancelled - the packet needed a rest'),
      ),
    );

    // 10. Active - Weekly scaffold rental
    final order10Id = await database.addRentalOrder(
      RentalOrdersCompanion.insert(
        orderNumber: 'SV-00010',
        customerId: jamesId,
        startDate: DateTime.now().subtract(const Duration(days: 6)),
        expectedReturnDate: DateTime.now().add(const Duration(days: 8)),
        status: const drift.Value(RentalConstants.statusActive),
        estimatedRentalCharge: const drift.Value(160.0),
        totalDeposit: const drift.Value(300.0),
        discount: const drift.Value(20.0),
        notes: const drift.Value('Vault discount applied'),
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
    final marker = File(p.join(directory.path, 'seedvault_keep_empty'));
    await marker.writeAsString('1');
    // Delete in reverse order of dependencies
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
