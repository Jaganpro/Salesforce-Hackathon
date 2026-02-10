/**
 * @description Invocable Apex service for the Order Status Agent.
 *              Looks up Order_Tracking__c records by order number and returns
 *              structured results for the agent to display.
 * @author Jag Valaiyapathy
 * @date 2026-02-09
 */
public with sharing class OrderStatusService {

    /**
     * @description Request wrapper — the agent sends the order number here.
     */
    public class Request {
        @InvocableVariable(label='Order Number' description='The order number to look up (e.g., ORD-1001)' required=true)
        public String order_number;
    }

    /**
     * @description Response wrapper — all fields the agent needs to display.
     */
    public class Response {
        @InvocableVariable(label='Order Found' description='Whether a matching order was found')
        public Boolean order_found;

        @InvocableVariable(label='Order Status' description='Current fulfillment status')
        public String order_status;

        @InvocableVariable(label='Tracking Number' description='Carrier tracking number')
        public String tracking_number;

        @InvocableVariable(label='Estimated Delivery' description='Estimated delivery date')
        public String estimated_delivery;

        @InvocableVariable(label='Customer Name' description='Name on the order')
        public String customer_name;

        @InvocableVariable(label='Order Amount' description='Order total in USD')
        public String order_amount;

        @InvocableVariable(label='Order Date' description='Date the order was placed')
        public String order_date;
    }

    /**
     * @description Look up order details by order number.
     * @param requests List of Request objects containing order numbers
     * @return List of Response objects with order details (or order_found=false)
     */
    @InvocableMethod(label='Check Order Status' description='Look up order tracking details by order number')
    public static List<Response> checkOrderStatus(List<Request> requests) {
        List<Response> responses = new List<Response>();

        for (Request req : requests) {
            Response res = new Response();
            res.order_found = false;

            if (String.isBlank(req.order_number)) {
                responses.add(res);
                continue;
            }

            String normalizedOrderNum = req.order_number.trim().toUpperCase();

            List<Order_Tracking__c> orders = [
                SELECT Order_Number__c, Status__c, Tracking_Number__c,
                       Estimated_Delivery__c, Customer_Name__c,
                       Order_Amount__c, Order_Date__c
                FROM Order_Tracking__c
                WHERE Order_Number__c = :normalizedOrderNum
                LIMIT 1
            ];

            if (!orders.isEmpty()) {
                Order_Tracking__c ord = orders[0];
                res.order_found = true;
                res.order_status = ord.Status__c;
                res.tracking_number = String.isNotBlank(ord.Tracking_Number__c)
                    ? ord.Tracking_Number__c : 'Not yet assigned';
                res.estimated_delivery = ord.Estimated_Delivery__c != null
                    ? ord.Estimated_Delivery__c.format() : 'Not available';
                res.customer_name = ord.Customer_Name__c ?? 'Unknown';
                res.order_amount = ord.Order_Amount__c != null
                    ? '$' + String.valueOf(ord.Order_Amount__c.setScale(2)) : 'Not available';
                res.order_date = ord.Order_Date__c != null
                    ? ord.Order_Date__c.format() : 'Not available';
            }

            responses.add(res);
        }

        return responses;
    }
}
