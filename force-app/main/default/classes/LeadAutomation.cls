public class LeadAutomation {
    // Automatically assign leads based on country
    public static void assignLeadsByCountry(List<Lead> newLeads) {
        for (Lead ld : newLeads) {
            if (ld.Country == 'USA') {
                ld.OwnerId = [SELECT Id FROM User WHERE Name = 'Sales USA' LIMIT 1].Id;
            } else if (ld.Country == 'India') {
                ld.OwnerId = [SELECT Id FROM User WHERE Name = 'Sales India' LIMIT 1].Id;
            }
        }
    }
    
    // Calculate lead score based on email and company
    public static void calculateLeadScore(List<Lead> newLeads) {
        for (Lead ld : newLeads) {
            Integer score = 0;
            if (ld.Email != null) score += 30;
            if (ld.Company != null) score += 30;
            if (ld.Phone != null) score += 20;
            if (ld.Industry == 'Technology') score += 20;
            ld.Lead_Score_c__c = score;
        }
    }
}
