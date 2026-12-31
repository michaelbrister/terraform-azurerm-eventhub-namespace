resource "azurerm_eventhub_consumer_group" "this" {
  for_each            = local.groups
  name                = each.value.name
  namespace_name      = azurerm_eventhub_namespace.this.name
  resource_group_name = var.resource_group_name
  eventhub_name       = azurerm_eventhub.this[each.value.hub].name
}
