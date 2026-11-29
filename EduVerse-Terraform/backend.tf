terraform {
  backend "azurerm" {
    resource_group_name  = "rg-eduverse-terraform-state"
    storage_account_name = "eduversetfstate5ba9f6d3"
    container_name       = "tfstate"
    key                  = "eduverse.terraform.tfstate"

    use_azuread_auth = true
    use_cli          = true
  }
}
