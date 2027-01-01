terraform{
    required_providers{
        azurerm = {
               source = "hashicorp/azurerm"
               version = "~>4.0"
        }
    }

    required_version = ">= 1.5.0"

      backend "azurerm" {
    resource_group_name  = "imigrant-help"
    storage_account_name = "jagseerstg123"
    container_name       = "cotainertf"
    key                  = "dev.terraform.tfstate"
  }

}

provider "azurerm" {
    features{}
    subscription_id = "68091150-801e-4498-8be2-e5d4bcf9919c"

}