module "prodrgsmodule" {
  source = "../../modules/terraform_resources group"
  rgs    = var.prodrgs_details

}

module "prodvnetmodule" {
    source = "../../modules/terrform_virtual_network"
    vnets = var.prodvnet_details
    depends_on = [ module.prodrgsmodule ]
  
}

module "prodsubnets_details" {
    source = "../../modules/terrform_subnet"
  subnets = var.prodsubnets_details
  depends_on = [ module.prodrgsmodule,module.prodvnetmodule ]
}

module "prodpip_details" {
    source = "../../modules/public ip"
    pip =var.prodpip_details
    depends_on = [ module.prodrgsmodule ]
  
}

module "prodnic_details" {
    source = "../../modules/terraform_network_intarface_card"
    nics =var.prodnic_details
    depends_on = [ module.prodrgsmodule,module.prodpip_details,module.prodsubnets_details ]
  
}

module "prodnsg_details" {
    source = "../../modules/terrform_network_security_group"
    nsgs = var.prodnsg_details
    depends_on = [module.prodnic_details,module.prodsubnets_details,module.prodpip_details  ]
  
}

module "prodvm_details" {
    source = "../../modules/terraform virtual_machine"
    vms = var.prodvm_details
    depends_on = [ module.prodnic_details,module.prodnsg_details ]
  
}