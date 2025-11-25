resource "azurerm_resource_group" "Rg_block" {
    for_each = var.rgs
  name     = each.value.name
  location = each.value.location
}