terraform {
  backend "azurerm" {
    resource_group_name  = "vehicle-rental-tfstate-rg"
    storage_account_name = "vehicletfstate8ceafb01"
    container_name       = "tfstate"
    key                  = "vehicle-rental.tfstate"
    use_azuread_auth     = true
    use_cli              = true
  }
}
