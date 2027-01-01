
output "public_ip_ids" {
  description = "Map of Public IP IDs"

  value = {
    for key, pip in azurerm_public_ip.publicip :
    key => pip.id
  }
}

output "public_ip_addresses" {
  description = "Map of Public IP addresses"

  value = {
    for key, pip in azurerm_public_ip.publicip :
    key => pip.ip_address
  }
}