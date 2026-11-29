terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.81"
    }
  }
    backend "azurerm" {
      resource_group_name  = "rg-state-projectA-dev-uks-001"
      storage_account_name = "ststateprojectadevuks002"
      container_name       = "state"
      key                  = "terraform.tfstate"
  }

}

provider "azurerm" {
  features {}
}
