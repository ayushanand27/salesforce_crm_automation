
# Salesforce CRM Automation

A Salesforce DX project that automates core CRM processes using Apex triggers, Apex services, and a Lightning Web Component dashboard. The code in this repo is **fully deployable** to a Salesforce org and powers a live lead management page.

## Features
- **Lead Scoring & Routing**  
  Automatically assigns leads to owners based on `Country` and calculates a numeric lead score using fields like Email, Company, Phone, and Industry.

- **Real-time Lead Dashboard (LWC)**  
  A `LeadDashboard` Lightning Web Component that shows:
  - Total open leads
  - High-priority leads (score > 70)
  - Conversion rate for leads created and converted this month

- **Contact Activity Tracking**  
  Every time a Contact is updated, a custom field is stamped with the most recent activity date.

- **DX-Friendly Deployment**  
  Standard Salesforce DX structure (`force-app/main/default`) with metadata files so the project can be deployed with a single CLI command.

## Implementation Details

### Apex Classes (`force-app/main/default/classes`)
- **LeadAutomation.cls**  
  - `assignLeadsByCountry(List<Lead>)` – routes leads to different users based on `Country` (e.g., USA/India).
  - `calculateLeadScore(List<Lead>)` – computes a score and writes to the custom field `Lead_Score_c__c`.

- **ContactService.cls**  
  - `updateLastActivity(List<Contact>)` – sets `last_activity_date__c` to `Date.today()` on contact updates.
  - `syncWithExternalSystem(Set<Id>)` – a `@future(callout=true)` method stub for integrating contacts with external systems.

- **LeadDashboardController.cls**  
  - `@AuraEnabled(cacheable=true) getLeadStats()` – returns a map with:
    - `totalLeads`
    - `highPriorityLeads` (score > 70)
    - `conversionRate` (percentage of leads converted this month vs. created this month)

### Triggers (`force-app/main/default/triggers`)
- **LeadAutomationTrigger.trigger**  
  After-insert/update trigger on `Lead` that calls `LeadAutomation.assignLeadsByCountry` and `LeadAutomation.calculateLeadScore`.

- **ContactActivityTrigger.trigger**  
  After-update trigger on `Contact` that calls `ContactService.updateLastActivity`.

### Lightning Web Component (`force-app/main/default/lwc/leadDashboard`)
- **leadDashboard.html / leadDashboard.js / leadDashboard.js-meta.xml**  
  - Wires to `LeadDashboardController.getLeadStats`.
  - Displays three key metrics in an SLDS card: total leads, high-priority leads, and conversion rate.
  - Exposed so it can be placed on an App Page, Home Page, or Record Page via Lightning App Builder.

## Custom Fields Required (in your org)
Create these custom fields before deploying or using the app:

- **Lead**  
  - Field Label: `Lead Score`  
  - API Name: `Lead_Score_c__c`  
  - Type: `Number(3,0)`

- **Contact**  
  - Field Label: `last activity date`  
  - API Name: `last_activity_date__c`  
  - Type: `Date`

## Deployment

You can use either the classic `sfdx` commands or the newer `@salesforce/cli` (`sf`) via `npx`.

### Using the new Salesforce CLI via npx (no PATH setup needed)

1. Clone this repository and open it in VS Code.
2. From the project root (`salesforce_crm_automation`), authenticate to your org:

   ```bash
   npx @salesforce/cli org login web --alias myplayground --set-default
   ```

3. Deploy the project source:

   ```bash
   npx @salesforce/cli project deploy start --source-dir force-app --target-org myplayground
   ```

4. In Salesforce Setup, use **Lightning App Builder** to add the `LeadDashboard` component to an App Page or Home Page.

### Using classic SFDX (if installed globally)

1. Authenticate:

   ```bash
   sfdx auth:web:login -d -a myplayground
   ```

2. Deploy:

   ```bash
   sfdx force:source:deploy -p force-app
   ```

## Technologies
- Salesforce Platform
- Apex (classes, triggers, async processing)
- Lightning Web Components (LWC)
- SOQL
- Salesforce DX / Salesforce CLI

## Project Structure
force-app/
├── main/
│  └── default/
│      ├── classes/   # Apex classes
│      ├── triggers/  # Apex triggers
│      ├── lwc/       # Lightning Web Components
│      └── flows/     # Salesforce Flows (placeholder)

## What I Learned / Demonstrated
- Designing end-to-end CRM automation from data model (custom fields) to backend logic (Apex) to UI (LWC).
- Building and deploying a Salesforce DX project using the modern Salesforce CLI (`@salesforce/cli`).
- Implementing Apex triggers and cacheable Apex controllers that are safe for bulk operations.
- Creating and wiring an LWC dashboard to Apex, and exposing it via Lightning App Builder.

## Author
Ayush Anand - MongoDB CRM Engineering Intern Applicant
>>>>>>> 1bfb9ea (work)
