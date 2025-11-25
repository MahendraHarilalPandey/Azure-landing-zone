
resource "azurerm_lb" "Lb_block" {
     for_each = var.LoadBalancer
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name

  frontend_ip_configuration {
    name                 = "PublicIPAddress"
    public_ip_address_id = data.azurerm_public_ip.LoadBalancerip[each.key].id
  }
}

resource "azurerm_lb_backend_address_pool" "LB_backend_pool_block" {
  for_each = var.LoadBalancer
  loadbalancer_id = azurerm_lb.Lb_block[each.key].id
  name            = each.value.backendpoolname
}

resource "azurerm_lb_probe" "azurerm_lb_probe_block" {
  for_each = var.LoadBalancer
  loadbalancer_id = azurerm_lb.Lb_block[each.key].id
  name            = each.value.probname
  port            = each.value.port
}

resource "azurerm_lb_rule" "azurerm_lb_rule_block" {
  for_each = var.LoadBalancer
  loadbalancer_id                = azurerm_lb.Lb_block[each.key].id
  name                           = each.value.lbrulename
  protocol                       = each.value.protocol
  frontend_port                  = each.value.frontend_port
  backend_port                   = each.value.backend_port
  frontend_ip_configuration_name = each.value.frontend_ip_configuration_name
}