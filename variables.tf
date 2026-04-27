variable "prefix" {
  description = "Prefix for all resource names"
  type        = string
  default     = "myapp"

  validation {
    condition     = length(var.prefix) <= 10
    error_message = "Prefix must be 10 characters or less."
  }
}

variable "environment" {
  description = "Deployment environment"
  type        = string

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "location" {
  description = "Azure region for all resources"
  type        = string
  default     = "westeurope"
}

variable "vnet_address_space" {
  description = "Address space for the virtual network"
  type        = string
  default     = "10.0.0.0/16"
}

variable "app_subnet_prefix" {
  description = "Address prefix for the app subnet"
  type        = string
  default     = "10.0.1.0/24"
}

variable "data_subnet_prefix" {
  description = "Address prefix for the data subnet"
  type        = string
  default     = "10.0.2.0/24"
}

variable "app_service_sku" {
  description = "SKU for the App Service Plan"
  type        = string
  default     = "B2"

  validation {
    condition     = contains(["B1", "B2", "B3", "P1v3", "P2v3", "P3v3"], var.app_service_sku)
    error_message = "App service SKU must be a valid Azure App Service SKU."
  }
}
