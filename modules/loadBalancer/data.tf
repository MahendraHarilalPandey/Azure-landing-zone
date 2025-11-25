data "azurerm_public_ip" "LoadBalancerip" {
    for_each = var.LoadBalancer
  name                = each.value.pip_name
  resource_group_name = each.value.resource_group_name
}