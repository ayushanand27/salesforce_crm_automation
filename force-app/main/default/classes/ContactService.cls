public class ContactService {
    // Update contact last activity date
    public static void updateLastActivity(List<Contact> contacts) {
        for (Contact con : contacts) {
            con.last_activity_date__c = Date.today();
        }
    }
    
    // Sync contact data with external systems
    @future(callout=true)
    public static void syncWithExternalSystem(Set<Id> contactIds) {
        // Integration logic here
        System.debug('Syncing contacts: ' + contactIds);
    }
}
