# Microsoft Purview Data Governance, DLP & Insider Risk Management

Enterprise data security blueprint implementing **Microsoft Purview**: **Sensitivity Labels & Auto-Labeling**, unified **Data Loss Prevention (DLP)** across Exchange, SharePoint, OneDrive, Teams, and Windows 11 Endpoints (IBAN, Credit Cards, National IDs), **7-Year Financial Retention Policies**, and **Insider Risk Management** exfiltration controls.

## Architecture Overview

![Microsoft Purview DLP & Compliance Architecture](docs/images/architecture.png)

## Deployment Workflow

![Microsoft Purview Deployment Flow](docs/images/deployment-flow.png)

## Repository Contents

| Path | Description |
|---|---|
| `scripts/Deploy-PurviewUnifiedDLP.ps1` | Connects to Security & Compliance PowerShell and deploys multi-location DLP policies in Simulation/Enforce mode with user override justification. |
| `scripts/Deploy-RetentionAndLegalHold.ps1` | Configures 7-year financial retention policies and automated Litigation Hold verification for executive/finance mailboxes. |
| `scripts/Audit-PurviewCompliancePosture.ps1` | Exports active Sensitivity Labels, DLP rules, Endpoint DLP coverage, and Retention policies to CSV. |
| `policies/dlp-sensitive-info-matrix.json` | Structured DLP rule matrix mapping Egypt/GCC/Global Sensitive Information Types (IBAN, CCN, Passport/ID) to enforcement actions. |
| `runbooks/purview-dlp-rollout-and-triage-sop.md` | 3-phase Simulation -> Coaching -> Block rollout methodology and Insider Risk alert triage SOP. |


## Operational Notes from Production

- Run every DLP rule in Simulation Mode for 14 days and review Activity Explorer before switching to Block; finance teams frequently export valid IBAN batches that require Business Justification override.

## Real-World Enterprise Context (Saudi Arabia & Egypt)

Data classification, Sensitivity Labeling, and unified M365 + Endpoint DLP deployment aligned with Saudi NCA ECC / SAMA and Egypt Personal Data Protection Law (PDPL) to block unauthorized leakage of IBANs, National IDs, and financial records.

## Prerequisites & Target Environment

| Requirement | Specification |
|---|---|
| **Licenses** | Microsoft 365 E5 Compliance or Purview Information Protection & DLP add-on |
| **Roles** | Compliance Administrator / Information Protection Admin (via PIM) |
| **PowerShell** | ExchangeOnlineManagement (`Connect-IPPSSession`) + Microsoft.Graph |
| **Endpoints** | Windows 11 devices onboarded to Microsoft Defender for Endpoint / Purview |

## Quick-Start Implementation Steps

1. **Clone & Review Parameters:**
   ```bash
   git clone https://github.com/Eng-WaleedHassan/microsoft-purview-dlp-insider-risk.git
   cd microsoft-purview-dlp-insider-risk
   ```
2. **Run PowerShell Automation & Compliance Audits:**
   ```powershell
   .\scripts\Audit-PurviewCompliancePosture.ps1
   .\scripts\Deploy-PurviewUnifiedDLP.ps1
   .\scripts\Deploy-RetentionAndLegalHold.ps1
   ```
3. **Import Policies, Queries & Dashboards:**
   Import `policies/dlp-sensitive-info-matrix.json` into Microsoft Sentinel / Defender XDR / Entra ID / Intune / Grafana and validate in Report-Only / Audit mode before enforcement.

## Post-Deployment Verification Commands

```bash
Get-Label | Format-Table DisplayName, Priority, Disabled
Get-DlpCompliancePolicy | Format-Table Name, Mode, Workload
Verify test IBAN/National ID email triggers DLP Policy Tip / Block & audit log event
```

## KSA & Egypt Multi-Site Topology & IP Plan

![microsoft-purview-dlp-insider-risk Topology](docs/images/topology-and-matrix.png)

## Enterprise IP Addressing & VLAN Allocation Plan (KSA & Egypt)

| Site / Segment | Subnet / CIDR | VLAN | Purpose & Security Zone |
|---|---|---|---|
| **Riyadh HQ — Core Servers & AD** | `10.10.10.0/24` | VLAN 10 | Domain Controllers, AD CS PKI, DNS/DHCP, Management |
| **Riyadh HQ — ERP & App Tier** | `10.10.20.0/24` | VLAN 20 | SQL Always On, VMware vCenter, ERP/SharePoint/RDS |
| **Riyadh HQ — Backup & Storage** | `10.10.30.0/24` | VLAN 30 | Veeam v12 Hardened Linux Immutable Repo, iSCSI/vSAN |
| **Cairo Operations / DR Site** | `10.20.10.0/24` | VLAN 10 | Cairo Local DC, Branch File Sync, Secondary Firewall |
| **Regional Branches (Jeddah/Dammam/Alex)** | `10.30.0.0/16` | VLAN 40 | Branch Users, POS/Kiosk, Branch Switching & Wi-Fi |
| **Azure UAE North Hub & Spokes** | `10.100.0.0/16` | Cloud VNet | GatewaySubnet, Azure Firewall, Private Endpoints, AVD |
| **Isolated OT / Medical IoT / Quarantine** | `10.90.0.0/24` | VLAN 90/999 | Zero-Trust Isolated Zone (No Direct Internet Egress) |


## Notion Workspace Integration

Import the bundled `notion/` folder (`notion/Notion-Project-Hub.md` + `notion/implementation-tasks.csv`) directly into **Notion** (*Settings → Import → Markdown & CSV*) for an interactive project hub and task board.

## Author, Services & Direct Contact

**Waleed Abdel Wanis Hassan Hassanin** — *Senior IT Infrastructure & Systems Engineer | Founder of ServaSpace*  
12+ years of hands-on enterprise experience across **Saudi Arabia (Riyadh — Council of Cooperative Societies, 2015–2024; Al Sabiqat Technical Consultant, 2024–Present)** and **Egypt (Cairo — Independent Senior Consultant & Founder of ServaSpace)**.

- **Personal CV & Portfolio Website:** [https://waleedhassan.servaspace.com](https://waleedhassan.servaspace.com) *(Official ATS Executive CV & PDF)*
- **Enterprise IT & Cloud Services:** [https://servaspace.com](https://servaspace.com)
- **WhatsApp (Primary):** [+20 103 7777 823](https://wa.me/201037777823)
- **WhatsApp (Secondary):** [+20 155 44 82 882](https://wa.me/201554482882)
- **LinkedIn:** [https://www.linkedin.com/in/Eng-WaleedHassan](https://www.linkedin.com/in/Eng-WaleedHassan)
- **GitHub:** [https://github.com/Eng-WaleedHassan](https://github.com/Eng-WaleedHassan)
- **Email:** [eng.waleedhassan12@gmail.com](mailto:eng.waleedhassan12@gmail.com)
- **Certifications:** Fortinet NSE 4 FortiOS (2026) | Microsoft SC-300, AZ-104, MD-102 (2026) | Cisco CCNP Enterprise | MCSE (Cloud, Productivity, SharePoint, Server) | MCSA | Veeam & VMware Enterprise Specialist
