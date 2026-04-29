# Modular Terraform for Azure VNet, NSGs, Key Vault and Log Analytics

Production-grade Azure infrastructure using Terraform. Deploys a fully networked, secure application environment with VNet isolation, managed identity, Key Vault integration, and App Service.

## Architecture

```
Azure Subscription
└── Resource Group
    ├── Virtual Network (10.0.0.0/16)
    │   ├── App Subnet (10.0.1.0/24) → NSG (HTTPS only)
    │   └── Data Subnet (10.0.2.0/24)
    ├── App Service Plan (Linux)
    │   └── App Service (VNet integrated, Managed Identity)
    ├── Storage Account (TLS 1.2, versioning, soft delete)
    └── Key Vault (RBAC, purge protection)
        └── Role Assignments (App → KV Secrets User, Storage Contributor)
```

## Features

- **VNet integration** — App Service isolated in dedicated subnet
- **Managed Identity** — no credentials stored, RBAC-based access
- **Key Vault** — RBAC auth, purge protection, 30-day soft delete
- **Storage** — TLS 1.2 enforced, blob versioning, 30-day retention
- **NSG** — HTTPS-only inbound, deny-all default rule
- **Remote state** — Azure Blob Storage backend
- **Input validation** — environment, SKU, and prefix constraints

## Prerequisites

- Terraform >= 1.5.0
- Azure CLI authenticated (`az login`)
- Storage account for remote state (update `backend` block in `main.tf`)

## Usage

```bash
# Clone the repo
git clone https://github.com/alilihic/terraform-azure-infrastructure
cd terraform-azure-infrastructure

# Copy and edit variables
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values

# Initialise and deploy
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

## Environments

```bash
# Deploy to dev
terraform apply -var="environment=dev"

# Deploy to prod
terraform apply -var="environment=prod" -var="app_service_sku=P1v3"
```

## Inputs

| Variable | Description | Default |
|---|---|---|
| `prefix` | Resource name prefix (max 10 chars) | `myapp` |
| `environment` | dev / staging / prod | required |
| `location` | Azure region | `westeurope` |
| `vnet_address_space` | VNet CIDR | `10.0.0.0/16` |
| `app_subnet_prefix` | App subnet CIDR | `10.0.1.0/24` |
| `data_subnet_prefix` | Data subnet CIDR | `10.0.2.0/24` |
| `app_service_sku` | App Service Plan SKU | `B2` |

## Outputs

| Output | Description |
|---|---|
| `resource_group_name` | Resource group name |
| `app_service_url` | App Service HTTPS URL |
| `app_service_identity` | Managed identity principal ID |
| `key_vault_uri` | Key Vault URI |
| `storage_account_name` | Storage account name |
| `vnet_id` | Virtual network resource ID |

## Author

Ali Lihic — [linkedin.com/in/ali-lihic](https://linkedin.com/in/ali-lihic)
