# Deployment Guide

## Method 1: VS Code with Salesforce CLI (Recommended)

### Install
```bash
npm install -g @salesforce/cli
sfdx --version
```

### Authenticate
```bash
sfdx auth:web:login -d -a mydevorg
```

### Create Project (if not already created)
```bash
sfdx force:project:create -n salesforce_crm_automation
cd salesforce_crm_automation
```

### Deploy
```bash
sfdx force:source:deploy -p force-app/main/default/classes
sfdx force:source:deploy -p force-app/main/default/triggers
sfdx force:source:deploy -p force-app/main/default/lwc
```

## Method 2: Manual Setup in Your Playground
- Go to **Setup → Developer Console**
- `File → New → Apex Class` - paste the Apex code
- `File → New → Apex Trigger` - paste the trigger code
- Use **Lightning App Builder** to place the LWC component on a page

## Method 3: GitHub Codespaces
- Fork this repository
- Enable GitHub Codespaces
- Use a pre-configured Salesforce environment
