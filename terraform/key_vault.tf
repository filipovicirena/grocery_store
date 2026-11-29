data "azurerm_client_config" "current" {}

resource "azurerm_key_vault" "main" {
  name                        = "gskv-${substr(replace(data.azurerm_client_config.current.subscription_id, "-", ""), 0, 8)}"
  location                    = var.location
  resource_group_name         = azurerm_resource_group.main.name
  rbac_authorization_enabled  = true
  enabled_for_disk_encryption = true
  tenant_id                   = data.azurerm_client_config.current.tenant_id
  soft_delete_retention_days  = 7
  purge_protection_enabled    = false


  sku_name = "standard"

}

resource "azurerm_key_vault_secret" "mongodb_uri" {
  name         = "mongodb-uri"
  value        = var.mongodb_uri
  key_vault_id = azurerm_key_vault.main.id
  depends_on = [
    azurerm_role_assignment.terraform_key_vault_secrets_officer
  ]
}

resource "azurerm_key_vault_secret" "jwt_secret" {
  name         = "jwt-secret"
  value        = var.jwt_secret
  key_vault_id = azurerm_key_vault.main.id
  depends_on = [
    azurerm_role_assignment.terraform_key_vault_secrets_officer
  ]
}