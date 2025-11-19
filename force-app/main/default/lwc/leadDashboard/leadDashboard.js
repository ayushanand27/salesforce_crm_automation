import { LightningElement, wire, track } from 'lwc';
import getLeadStats from '@salesforce/apex/LeadDashboardController.getLeadStats';

export default class LeadDashboard extends LightningElement {
    @track totalLeads = 0;
    @track highPriorityLeads = 0;
    @track conversionRate = 0;

    @wire(getLeadStats)
    wiredLeadStats({ error, data }) {
        if (data) {
            this.totalLeads = data.totalLeads;
            this.highPriorityLeads = data.highPriorityLeads;
            this.conversionRate = data.conversionRate;
        } else if (error) {
            // eslint-disable-next-line no-console
            console.error('Error:', error);
        }
    }
}
