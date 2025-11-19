public class LeadDashboardController {
    @AuraEnabled(cacheable=true)
    public static Map<String, Integer> getLeadStats() {
        Map<String, Integer> stats = new Map<String, Integer>();
        
        // Total leads
        stats.put('totalLeads', [SELECT COUNT() FROM Lead WHERE Status != 'Converted']);
        
        // High priority leads (score > 70)
        stats.put('highPriorityLeads', [SELECT COUNT() FROM Lead WHERE Lead_Score_c__c > 70 AND Status != 'Converted']);
        
        // Conversion rate (this month)
        Integer converted = [SELECT COUNT() FROM Lead WHERE ConvertedDate = THIS_MONTH];
        Integer total = [SELECT COUNT() FROM Lead WHERE CreatedDate = THIS_MONTH];
        stats.put('conversionRate', total > 0 ? ((converted * 100) / total) : 0);
        
        return stats;
    }
}
