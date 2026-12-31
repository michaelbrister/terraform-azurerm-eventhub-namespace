resource "azurerm_eventhub_namespace" "this" {
  name                          = local.name
  resource_group_name           = var.resource_group_name
  location                      = var.location
  tags                          = local.tags
  sku                           = "Standard"
  capacity                      = var.capacity
  auto_inflate_enabled          = var.maximum_throughput_units != null
  maximum_throughput_units      = var.maximum_throughput_units
  minimum_tls_version           = "1.2"
  local_authentication_enabled  = false
  public_network_access_enabled = var.public_network_access_enabled
  identity { type = "SystemAssigned" }
}
