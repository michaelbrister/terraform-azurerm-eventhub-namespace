provider "azurerm" {
  features {}
}

module "example" {
  source              = "../.."
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  hubs                = { telemetry = { consumer_groups = ["analytics"] } }
}
