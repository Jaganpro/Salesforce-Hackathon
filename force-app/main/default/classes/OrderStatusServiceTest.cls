/**
 * @description Test class for OrderStatusService.
 *              Covers: found, not-found, blank input, and case-insensitive lookup.
 * @author Jag Valaiyapathy
 * @date 2026-02-09
 */
@IsTest
private class OrderStatusServiceTest {

    @TestSetup
    static void setupData() {
        Order_Tracking__c testOrder = new Order_Tracking__c(
            Order_Number__c = 'ORD-1001',
            Status__c = 'Shipped',
            Tracking_Number__c = 'TRK-SF2025-001',
            Estimated_Delivery__c = Date.today().addDays(3),
            Customer_Name__c = 'Sarah Johnson',
            Customer_Email__c = 'sarah.johnson@example.com',
            Order_Amount__c = 149.99,
            Order_Date__c = Date.today().addDays(-5)
        );
        insert testOrder;
    }

    @IsTest
    static void testOrderFound() {
        OrderStatusService.Request req = new OrderStatusService.Request();
        req.order_number = 'ORD-1001';

        Test.startTest();
        List<OrderStatusService.Response> results = OrderStatusService.checkOrderStatus(
            new List<OrderStatusService.Request>{ req }
        );
        Test.stopTest();

        Assert.areEqual(1, results.size(), 'Should return exactly one response');
        Assert.isTrue(results[0].order_found, 'Order should be found');
        Assert.areEqual('Shipped', results[0].order_status, 'Status should be Shipped');
        Assert.areEqual('TRK-SF2025-001', results[0].tracking_number, 'Tracking number mismatch');
        Assert.areEqual('Sarah Johnson', results[0].customer_name, 'Customer name mismatch');
        Assert.isTrue(results[0].order_amount.contains('149.99'), 'Order amount should contain 149.99');
    }

    @IsTest
    static void testOrderNotFound() {
        OrderStatusService.Request req = new OrderStatusService.Request();
        req.order_number = 'ORD-9999';

        Test.startTest();
        List<OrderStatusService.Response> results = OrderStatusService.checkOrderStatus(
            new List<OrderStatusService.Request>{ req }
        );
        Test.stopTest();

        Assert.areEqual(1, results.size(), 'Should return exactly one response');
        Assert.isFalse(results[0].order_found, 'Order should NOT be found');
        Assert.isNull(results[0].order_status, 'Status should be null for missing order');
    }

    @IsTest
    static void testBlankOrderNumber() {
        OrderStatusService.Request req = new OrderStatusService.Request();
        req.order_number = '';

        Test.startTest();
        List<OrderStatusService.Response> results = OrderStatusService.checkOrderStatus(
            new List<OrderStatusService.Request>{ req }
        );
        Test.stopTest();

        Assert.areEqual(1, results.size(), 'Should return exactly one response');
        Assert.isFalse(results[0].order_found, 'Order should NOT be found for blank input');
    }

    @IsTest
    static void testCaseInsensitiveLookup() {
        OrderStatusService.Request req = new OrderStatusService.Request();
        req.order_number = 'ord-1001';

        Test.startTest();
        List<OrderStatusService.Response> results = OrderStatusService.checkOrderStatus(
            new List<OrderStatusService.Request>{ req }
        );
        Test.stopTest();

        Assert.areEqual(1, results.size(), 'Should return exactly one response');
        Assert.isTrue(results[0].order_found, 'Order should be found with lowercase input');
        Assert.areEqual('Shipped', results[0].order_status, 'Status should match regardless of case');
    }
}
