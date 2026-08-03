terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}


provider "azurerm" {
   features {}
   subscription_id = "61aa9c7f-5f5e-4a97-8778-aaffc8afba47"
}