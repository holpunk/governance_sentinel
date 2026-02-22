# Sentinel Policies Documentation

This document outlines the specific Sentinel rules implemented in this repository. Ensure your Terraform configurations comply with the following requirements to pass the Sentinel checks.

---

## 🏛️ BaFin (BAIT / VAIT) Policies

These policies enforce strict regulations required by the German Federal Financial Supervisory Authority (BaFin) for IT infrastructure and operational resilience.

### `vait-bait-iam.sentinel`
*   **Purpose**: Enforces the Principle of Least Privilege and Segregation of Duties.
*   **Requirement**: Custom Azure Role Definitions (`azurerm_role_definition`) must **not** contain wildcard (`*`) permissions in any `actions` or `data_actions` blocks. All permissions must be explicitly scoped.

### `vait-bait-ha-dr.sentinel`
*   **Purpose**: Fulfills High Availability and Disaster Recovery mandates.
*   **Requirement**: All Azure Virtual Machines (`azurerm_linux_virtual_machine`, `azurerm_windows_virtual_machine`, etc.) must be assigned to either an **Availability Zone** or an **Availability Set**.

### `vait-bait-secrets.sentinel`
*   **Purpose**: Hardens cryptographic material and secret stores against network intrusion.
*   **Requirement**: Azure Key Vaults (`azurerm_key_vault`) must have `public_network_access_enabled = false` OR their `network_acls` block must enforce a `default_action` of `Deny`.

### `vait-bait-data-residency.sentinel`
*   **Purpose**: Enforces strict Data Sovereignty.
*   **Requirement**: All deployed resources must reside exclusively in the allowed German regions: `germanywestcentral` or `germanynorth`.

### `vait-bait-encryption.sentinel`
*   **Purpose**: Enforces Encryption in Transit and at Rest.
*   **Requirement**: 
    - Storage Accounts must have `enable_https_traffic_only = true` and `min_tls_version = "TLS1_2"`.
    - SQL Databases must have Transparent Data Encryption (`transparent_data_encryption_enabled = true`).

### `vait-bait-networking.sentinel`
*   **Purpose**: Restricts administrative public network access.
*   **Requirement**: Network Security Groups (NSGs) must explicitly deny inbound traffic on ports `22` (SSH) and `3389` (RDP) from `0.0.0.0/0`. PaaS services like SQL and Storage should ideally disable public access.

### `vait-bait-logging.sentinel`
*   **Purpose**: Enforces system observability and auditing.
*   **Requirement**: Critical infrastructure (Key Vaults, Firewalls, AKS, App Gateways) must have corresponding Azure Monitor Diagnostic Settings (`azurerm_monitor_diagnostic_setting`) deployed.

### `vait-bait-backup.sentinel`
*   **Purpose**: Safeguards against data loss and ransomware.
*   **Requirement**: Azure Key Vaults must have `soft_delete_retention_days` set to 7 or more, and `purge_protection_enabled` must be `true`.

---

## 🔒 ISO 27001 Policies

These policies ensure that infrastructure aligns with ISO 27001 information security controls.

### `iso-27001-antimalware.sentinel`
*   **Purpose**: Validates Malware Protection (A.12.2.1).
*   **Requirement**: Virtual Machines deployed in the environment must be configured with the IaaS Antimalware extension (`azurerm_virtual_machine_extension` with publisher `Microsoft.Azure.Security`).

### `iso-27001-retention.sentinel`
*   **Purpose**: Validates Log Retention periods for forensic analysis (A.12.4.3).
*   **Requirement**: Diagnostic settings log retention policies (`retention_policy.days`) must be configured to at least 90 days, or `0` for indefinite retention.

### `iso-27001-tagging.sentinel`
*   **Purpose**: Enforces Asset Management mapping (A.8.1.1).
*   **Requirement**: All managed Azure resources must possess the following mandatory tags: `Owner`, `Environment`, and `Confidentiality`.

### `iso-27001-waf.sentinel`
*   **Purpose**: Protects web applications against public threats (A.14.1.2).
*   **Requirement**: Deployed Azure Application Gateways must be enabled with a Web Application Firewall (WAF) tier and active configuration.
