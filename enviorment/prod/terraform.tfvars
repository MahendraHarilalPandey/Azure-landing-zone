prodrgs_details = {
  rg1 = {
    name     = "prodtodoinfra-rg"
    location = " west us"
  }
}

prodvnet_details = {
  vnet1 = {
    name                = "prodtodoinfravnet"
    location            = " west us"
    resource_group_name = "prodtodoinfra-rg"
    address_space       = ["10.0.0.0/16"]
  }
}

prodsubnets_details = {
  subnet1 = {
    name                 = "prodtodosubnet"
    resource_group_name  = "prodtodoinfra-rg"
    virtual_network_name = "prodtodoinfravnet"
    address_prefixes     = ["10.0.3.0/24"]
  }
}

prodpip_details = {
  pip1 = {
    name                = "prodtodoinfra-pip"
    resource_group_name = "prodtodoinfra-rg"
    location            = " west us"
    allocation_method   = "Static"
    sku                 = "Standard"
  }
}

prodnic_details = {
  nic1 = {
    name                 = "prodtodoinfra-nic"
    location             = "west us"
    resource_group_name  = "prodtodoinfra-rg"
    virtual_network_name = "prodtodoinfravnet"
    subnet_name          = "prodtodosubnet"
    pip_name             = "prodtodoinfra-pip"
  }
}

prodnsg_details = {
  nsg1 = {
    name                 = "prodtodofrontnsg"
    location             = "west us"
    resource_group_name  = "prodtodoinfra-rg"
    virtual_network_name = "prodtodoinfravnet"
    subnet_name          = "prodtodosubnet"
    nicname              = "prodtodoinfra-nic"
  }
}

prodvm_details = {
  vm1 = {
    name                 = "prodtodofrontvm"
    resource_group_name  = "prodtodoinfra-rg"
    virtual_network_name = "prodtodoinfravnet"
    subnet_name          = "prodtodosubnet"
    nicname              = "prodtodoinfra-nic"
    location             = "west us"
    size                 =  "Standard_F2"
    admin_username       = "devopsinsider"
    admin_password       = "admin@1234"

    os_disk_caching      = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                ="UbuntuServer"
    sku                  = "16.04-LTS"
    version              = "latest"

  }
}

