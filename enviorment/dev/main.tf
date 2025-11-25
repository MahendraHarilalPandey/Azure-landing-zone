module "RGmodule" {
  source = "../../modules/terraform_resources group"
  rgs    = var.rgs_details
}

module "vnetmodule" {
  source     = "../../modules/terrform_virtual_network"
  vnets      = var.vnet_details
  depends_on = [module.RGmodule]
}

module "subnetmodule" {
  source     = "../../modules/terrform_subnet"
  subnets    = var.subnet_details
  depends_on = [module.vnetmodule]

}

module "nicmodule" {
  source     = "../../modules/terraform_network_intarface_card"
  nics       = var.nic_details
  depends_on = [module.RGmodule, module.subnetmodule, module.pipmodule]

}

module "vmmodule" {
  source     = "../../modules/terraform virtual_machine"
  vms        = var.vm_details
  depends_on = [module.nicmodule]

}

module "pipmodule" {
  source     = "../../modules/public ip"
  pip        = var.pip_details
  depends_on = [module.RGmodule]

}

module "nsgmodule" {
  source     = "../../modules/terrform_network_security_group"
  nsgs       = var.nsg_details
  depends_on = [module.RGmodule, module.nicmodule]

}

# module "bastionmodule" {
#   source     = "../../modules/Bastion"
#   bastion    = var.bastion_details
#   depends_on = [module.RGmodule, module.subnetmodule, module.pipmodule]
# }

module "LoadBalancermodule" {
  source       = "../../modules/loadBalancer"
  LoadBalancer = var.LoadBalancer_details
  depends_on   = [module.pipmodule, module.RGmodule, ]


}
# module "keyvalutmodule" {
#   source = "../../modules/keyvault"
#   keyvalut = var.keyvault_details
#   depends_on = [ module.RGmodule ]

# }