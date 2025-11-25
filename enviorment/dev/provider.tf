terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.52.0"
    }
  }
}

provider "azurerm" {
  features {

  }
  subscription_id = "e68115ea-4d91-49bd-814a-4725aba743a1"
}