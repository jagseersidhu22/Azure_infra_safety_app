output "subnet_ids" {
  description = "Map of subnet IDs"
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.id }
}

output "subnet_names" {
  description = "Map of subnet names"
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.name }
}

output "subnet_address_prefixes" {
  description = "Map of subnet address prefixes"
  value       = { for key, subnet in azurerm_subnet.subnet : key => subnet.address_prefixes }
}