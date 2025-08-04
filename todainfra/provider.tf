terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.36.0"
    }
  }
  backend "azurerm" {
    resource_group_name  = "AnujPipe-rg"
    storage_account_name = "hemustorage"
    container_name       = "hemucontainer"
    key                  = "hemu.tfstate"

  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "4a8937a7-b294-4a1f-8d31-79bbb1a4c17f"
}