provider "azurerm" {
  features {}
}

module "example" {
  source                        = "../.."
  workload                      = "orders"
  environment                   = "dev"
  resource_group_name           = "rg-orders"
  location                      = "eastus"
  hubs                          = { telemetry = { consumer_groups = ["analytics"] } }
  maximum_throughput_units      = 4
  private_endpoint_enabled      = true
  private_endpoint_subnet_id    = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/virtualNetworks/vnet-orders/subnets/workloads"
  private_dns_zone_ids          = ["/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.Network/privateDnsZones/privatelink.servicebus.windows.net"]
  monitoring                    = { diagnostics = { workspace_id = "/subscriptions/11111111-1111-4111-8111-111111111111/resourceGroups/rg-orders/providers/Microsoft.OperationalInsights/workspaces/law-orders" } }
  public_network_access_enabled = false
}
