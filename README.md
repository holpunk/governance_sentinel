# Governance Sentinel Policies

This repository contains HashiCorp Sentinel policies designed to enforce governance, security, and compliance across Azure infrastructure deployed via Terraform. The policies ensure that all infrastructure modifications adhere strictly to defined regulatory frameworks.

## Supported Frameworks

*   **BAIT / VAIT (BaFin)**: Policies enforcing rigorous German financial regulatory requirements on Identity and Access Management, High Availability, Secret Management, Data Residency, and Network Operations.
*   **ISO 27001**: Policies fulfilling international standards for information security management, including malware protection, resource lifecycle, and cryptographic controls.

## Usage

This repository is built to be integrated with **Terraform Cloud** or **Terraform Enterprise**.

1. Connect this VCS repository to your Terraform Cloud organization under **Settings > Policies**.
2. Ensure the policy set is applied to the relevant workspaces.
3. Sentinel will automatically run as a gate during the Terraform `plan` phase, and will enforce rules based on their configuration in `sentinel.hcl`.

### Testing Locally

If you have the Sentinel CLI installed locally, you can test policies against mocked plan data:

```bash
# Format the policies
sentinel fmt rules/*.sentinel sentinel.hcl

# Apply a single policy against mock data (if available in test/)
sentinel apply -trace rules/<policy-name>.sentinel
```

## Documentation

For a detailed breakdown of every policy, its exact requirements, and how to govern your infrastructure to pass these checks, please refer to the **[POLICIES.md](./POLICIES.md)** document.
