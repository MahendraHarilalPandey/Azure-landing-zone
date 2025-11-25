rgs_details = {
  rg1 = {
    name     = "todoinfra-rg"
    location = " west us"
  }
  # rg2 = {
  #   name     = "todoinfra-rg"
  #   location = " west us"
  # }
}

vnet_details = {
  vnet1 = {
    name                = "todoinfravnet"
    location            = " west us"
    resource_group_name = "todoinfra-rg"
    address_space       = ["10.0.0.0/16"]
  }
  # vnet2 = {
  #   name                = "todoinfravnet"
  #   location            = " west us"
  #   resource_group_name = "todoinfra-rg"
  #   address_space       = ["10.0.0.0/16"]
  # }

}

subnet_details = {
  subnet1 = {
    name                 = "todosubnet"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "todosubnet2"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    address_prefixes     = ["10.0.2.0/24"]
  }
  subnet3 = {
    name                 = "AzureBastionSubnet"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    address_prefixes     = ["10.0.3.0/24"]
  }

}
pip_details = {
  pip1 = {
    name                = "todoinfra-pip"
    resource_group_name = "todoinfra-rg"
    location            = " west us"
    allocation_method   = "Static"
    sku                 = "Standard"
  }


  pip2 = {
    name                = "todoinfra-pip2"
    resource_group_name = "todoinfra-rg"
    location            = " west us"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
  # pip3 = {
  #   name                = "todoinfra-pip3"
  #   resource_group_name = "todoinfra-rg"
  #   location            = " west us"
  #   allocation_method   = "Static"
  #   sku                 = "Standard"
  # }

  pip4 = {
    name                = "todoinfra-pip4"
    resource_group_name = "todoinfra-rg"
    location            = " west us"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}


nic_details = {
  nic1 = {
    name                 = "todoinfra-nic"
    location             = "west us"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    subnet_name          = "todosubnet"
    pip_name             = "todoinfra-pip"
  }

  nic2 = {
    name                 = "todoinfra-nic2"
    location             = "west us"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    subnet_name          = "todosubnet2"
    pip_name             = "todoinfra-pip2"
  }

}

nsg_details = {
  nsg1 = {
    name                 = "todofrontnsg"
    location             = "west us"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    subnet_name          = "todosubnet"
    nicname              = "todoinfra-nic"
  }
  nsg2 = {
    name                 = "todofrontnsg2"
    location             = "west us"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    subnet_name          = "todosubnet2"
    nicname              = "todoinfra-nic2"
  }

}




vm_details = {
  vm1 = {
    name                 = "todofrontvm"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    subnet_name          = "todosubnet"
    nicname              = "todoinfra-nic"
    location             = "west us"
    size                 = "Standard_F2"
    admin_username       = "devopsinsider"
    admin_password       = "admin@1234"

    os_disk_caching      = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"

  }
  vm2 = {
    name                 = "todofrontvm2"
    resource_group_name  = "todoinfra-rg"
    virtual_network_name = "todoinfravnet"
    subnet_name          = "todosubnet2"
    nicname              = "todoinfra-nic2"
    location             = "west us"
    size                 = "Standard_F2"
    admin_username       = "devopsinsider"
    admin_password       = "admin@1234"

    os_disk_caching      = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"

  }
}

# bastion_details = {
#   bastion1 = {
#     name                 = "todoinfrabastion"
#     location             = "west us"
#     resource_group_name  = "todoinfra-rg"
#     subnet_name          = "AzureBastionSubnet"
#     virtual_network_name = "todoinfravnet"
#     pip_name             = "todoinfra-pip3"
#   }
# }

LoadBalancer_details = {
  LoadBalancer1 = {
    name                           = "todoLoadBalancer"
    location                       = "west us"
    resource_group_name            = "todoinfra-rg"
    pip_name                       = "todoinfra-pip4"
    backendpoolname                = "todobackendpool"
    probname                       = "todoprob"
    port                           = "22"
    lbrulename                     = "todolblrule"
    protocol                       = "Tcp"
    frontend_port                  = "3389"
    backend_port                   = "3389"
    frontend_ip_configuration_name = "PublicIPAddress"
  }
}
