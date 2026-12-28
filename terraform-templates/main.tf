terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_network_security_group" "lab" {
  name                = "NSG-TERRAFORM-LAB"
  location            = "eastus2"
  resource_group_name = "Practice-skills"

  tags = {
    Environment = "Lab"
    ManagedBy   = "Terraform"
  }
}
