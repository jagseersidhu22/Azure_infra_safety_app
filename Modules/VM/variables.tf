variable "virtual_machines" {
  type = map(object({

    name                = string
    resource_group_name = string
    location            = string
    size                = string

    admin_username = string
    public_key     = string

    network_interface_ids = list(string)

  }))
}