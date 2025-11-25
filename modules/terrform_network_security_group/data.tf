data "azurerm_network_interface" "intarface_block" {
    for_each = var.nsgs
  name                = each.value.nicname
  resource_group_name = each.value.resource_group_name
    
  }