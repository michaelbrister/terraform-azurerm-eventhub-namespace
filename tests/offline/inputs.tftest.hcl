variables {
  workload            = "orders"
  environment         = "dev"
  resource_group_name = "rg-orders"
  location            = "eastus"
  hubs                = { telemetry = { consumer_groups = ["analytics"] } }
}
run "naming" {
  command = plan
  assert {
    condition     = local.name == "${local.caf_prefix}-orders-dev"
    error_message = "Check generated name."
  }
}
run "invalid_hubs" {
  command = plan
  variables { hubs = { bad = { retention_days = 8 } } }
  expect_failures = [var.hubs]
}
run "invalid_maximum_throughput_units" {
  command = plan
  variables { maximum_throughput_units = 1 }
  expect_failures = [var.maximum_throughput_units]
}
