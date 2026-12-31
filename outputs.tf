output "id" {
  description = "Id."
  value       = azurerm_eventhub_namespace.this.id
}

output "name" {
  description = "Name."
  value       = azurerm_eventhub_namespace.this.name
}

output "principal_id" {
  description = "Principal id."
  value       = azurerm_eventhub_namespace.this.identity[0].principal_id
}

output "hub_ids" {
  description = "Hub ids."
  value       = { for k, v in azurerm_eventhub.this : k => v.id }
}

output "consumer_group_ids" {
  description = "Consumer group ids."
  value       = { for k, v in azurerm_eventhub_consumer_group.this : k => v.id }
}

output "monitor_metric_alert_ids" {
  description = "Monitor metric alert ids."
  value       = { for k, v in module.monitor_metric_alert : k => v.id }
}

output "diagnostic_setting_id" {
  description = "Diagnostic setting id."
  value       = one(module.diagnostics[*].id)
}

output "activity_alert_ids" {
  description = "Activity alert ids."
  value       = { for k, v in module.activity_alert : k => v.id }
}

output "private_endpoint_id" {
  description = "Optional endpoint resource ID."
  value       = one(module.private_endpoint[*].id)
}
