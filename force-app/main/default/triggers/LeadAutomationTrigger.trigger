trigger LeadAutomationTrigger on Lead (after insert, after update) {
    if (Trigger.isAfter && Trigger.isInsert) {
        LeadAutomation.assignLeadsByCountry(Trigger.new);
        LeadAutomation.calculateLeadScore(Trigger.new);
    }
}
