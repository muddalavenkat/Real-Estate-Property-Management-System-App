public class MaintenanceRequestHandler {

    public static void assignVendor(
        List<Maintenance_Request__c> requestList
    ) {

        List<Vendor__c> vendors = [
            SELECT Id, Name, Assigned_Workload__c
            FROM Vendor__c
            ORDER BY Assigned_Workload__c ASC
            LIMIT 1
        ];

        if(vendors.isEmpty()) {
            return;
        }

        Vendor__c leastLoadedVendor = vendors[0];

        for(Maintenance_Request__c req : requestList) {

            if(req.Vendor__c == null) {

                req.Vendor__c = leastLoadedVendor.Id;

                leastLoadedVendor.Assigned_Workload__c =
                    leastLoadedVendor.Assigned_Workload__c + 1;
            }
        }

        update leastLoadedVendor;
    }
}