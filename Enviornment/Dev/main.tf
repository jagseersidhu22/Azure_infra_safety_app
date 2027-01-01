module "resource_group" {
  
  source = "../../Modules/resource_group"
  resource_groups = {
  app = {
    name     = "rg-dev-app"
    location = "Australia East"
  }

}

}


module "vnet" {
    source = "../../modules/vnet"
    virtual_networks = {
      app_vnet = {
        name = "vnet-app"
        location = "Australia East"
        resource_group_name = module.resource_group.resource_group_names["app"] 
        address_space = ["10.0.0.0/16"]
 
      }
    }
}

module "subnet" {

  source = "../../modules/Subnet"
  subnets = {
    frontend = {
    name = "frontsubnet"
    resource_group_name = module.resource_group.resource_group_names["app"]
    virtual_network_name =  module.vnet.vnet_names ["app_vnet"]
    address_prefixes =  ["10.0.1.0/24"]
  }

  }
}


module "public_ip" {
  source = "../../modules/public_ip"
  public_ips = {
    frontend_public_ip = {
      name = "frontend-publicip"
      location = "Australia East"
      resource_group_name = module.resource_group.resource_group_names["app"]

    }
  }
}


module "nic" {
  source = "../../modules/nic"

  nics = {
    app-nic = {
      name = "appnic"
      location = "Australia East"
      resource_group_name = module.resource_group.resource_group_names["app"]
      subnet_id = module.subnet.subnet_ids["frontend"]
      public_ip_address_id = module.public_ip.public_ip_ids["frontend_public_ip"]
    }
  }
}

module "vm" {
  source = "../../modules/VM"

  virtual_machines = {
    frontend_vm = {
      name = "frontendvm"
      location = "Australia East"
      resource_group_name = module.resource_group.resource_group_names["app"]
      size = "Standard_B2s"
      admin_username = "azureuser"
      public_key = file(pathexpand("~/.ssh/azure_vm.pub"))
      network_interface_ids = [
  module.nic.nic_ids["app-nic"]
]
    }
  }
}