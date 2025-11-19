trigger ContactActivityTrigger on Contact (after update) {
    if (Trigger.isAfter) {
        ContactService.updateLastActivity(Trigger.new);
    }
}
