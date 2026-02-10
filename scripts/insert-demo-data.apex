// Insert 5 sample Order_Tracking__c records for hackathon demo
List<Order_Tracking__c> orders = new List<Order_Tracking__c>{
    new Order_Tracking__c(
        Order_Number__c = 'ORD-1001',
        Status__c = 'Shipped',
        Tracking_Number__c = 'TRK-SF2025-001',
        Estimated_Delivery__c = Date.today().addDays(3),
        Customer_Email__c = 'sarah.johnson@example.com',
        Customer_Name__c = 'Sarah Johnson',
        Order_Amount__c = 149.99,
        Order_Date__c = Date.today().addDays(-5)
    ),
    new Order_Tracking__c(
        Order_Number__c = 'ORD-1002',
        Status__c = 'Delivered',
        Tracking_Number__c = 'TRK-SF2025-002',
        Estimated_Delivery__c = Date.today().addDays(-1),
        Customer_Email__c = 'mike.chen@example.com',
        Customer_Name__c = 'Mike Chen',
        Order_Amount__c = 299.50,
        Order_Date__c = Date.today().addDays(-10)
    ),
    new Order_Tracking__c(
        Order_Number__c = 'ORD-1003',
        Status__c = 'Processing',
        Tracking_Number__c = '',
        Estimated_Delivery__c = Date.today().addDays(7),
        Customer_Email__c = 'emma.davis@example.com',
        Customer_Name__c = 'Emma Davis',
        Order_Amount__c = 75.00,
        Order_Date__c = Date.today()
    ),
    new Order_Tracking__c(
        Order_Number__c = 'ORD-1004',
        Status__c = 'In Transit',
        Tracking_Number__c = 'TRK-SF2025-004',
        Estimated_Delivery__c = Date.today().addDays(2),
        Customer_Email__c = 'james.wilson@example.com',
        Customer_Name__c = 'James Wilson',
        Order_Amount__c = 524.75,
        Order_Date__c = Date.today().addDays(-3)
    ),
    new Order_Tracking__c(
        Order_Number__c = 'ORD-1005',
        Status__c = 'Cancelled',
        Tracking_Number__c = '',
        Estimated_Delivery__c = null,
        Customer_Email__c = 'lisa.martinez@example.com',
        Customer_Name__c = 'Lisa Martinez',
        Order_Amount__c = 89.99,
        Order_Date__c = Date.today().addDays(-7)
    )
};

insert orders;
System.debug('Successfully inserted ' + orders.size() + ' demo Order_Tracking__c records');
for (Order_Tracking__c ord : orders) {
    System.debug('  → ' + ord.Order_Number__c + ' | ' + ord.Status__c + ' | ' + ord.Customer_Name__c);
}
