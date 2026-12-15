# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform from "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/virtualNetworks/vnet-indiasouthcentral-2/subnets/snet-indiasouthcentral-1"
resource "azurerm_subnet" "main" {
  address_prefixes                              = ["172.16.0.0/24"]
  default_outbound_access_enabled               = true
  name                                          = "snet-indiasouthcentral-1"
  private_endpoint_network_policies             = "Disabled"
  private_link_service_network_policies_enabled = true
  resource_group_name                           = "vehicle-rental-rg"
  service_endpoint_policy_ids                   = []
  service_endpoints                             = []
  sharing_scope                                 = null
  virtual_network_name                          = "vnet-indiasouthcentral-2"
}

# __generated__ by Terraform from "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/publicIPAddresses/vehicle-rental-ip"
resource "azurerm_public_ip" "main" {
  allocation_method       = "Static"
  ddos_protection_mode    = "VirtualNetworkInherited"
  ddos_protection_plan_id = null
  domain_name_label       = null
  domain_name_label_scope = null
  edge_zone               = null
  idle_timeout_in_minutes = 4
  ip_tags                 = {}
  ip_version              = "IPv4"
  location                = "indiasouthcentral"
  name                    = "vehicle-rental-ip"
  public_ip_prefix_id     = null
  resource_group_name     = "vehicle-rental-rg"
  reverse_fqdn            = null
  sku                     = "Standard"
  sku_tier                = "Regional"
  tags                    = {}
  zones                   = []
}

# __generated__ by Terraform from "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkInterfaces/vehicle-rental384"
resource "azurerm_network_interface" "main" {
  accelerated_networking_enabled = false
  auxiliary_mode                 = null
  auxiliary_sku                  = null
  dns_servers                    = []
  edge_zone                      = null
  internal_dns_name_label        = null
  ip_forwarding_enabled          = false
  location                       = "indiasouthcentral"
  name                           = "vehicle-rental384"
  resource_group_name            = "vehicle-rental-rg"
  tags                           = {}
  ip_configuration {
    name                          = "ipconfig1"
    primary                       = true
    private_ip_address            = "172.16.0.4"
    private_ip_address_allocation = "Dynamic"
    private_ip_address_version    = "IPv4"
    public_ip_address_id          = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/publicIPAddresses/vehicle-rental-ip"
    subnet_id                     = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/virtualNetworks/vnet-indiasouthcentral-2/subnets/snet-indiasouthcentral-1"
  }
}

# __generated__ by Terraform from "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkSecurityGroups/vehicle-rental-nsg"
resource "azurerm_network_security_group" "main" {
  location            = "indiasouthcentral"
  name                = "vehicle-rental-nsg"
  resource_group_name = "vehicle-rental-rg"
  security_rule = [{
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "22"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "SSH"
    priority                                   = 340
    protocol                                   = "Tcp"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
    }, {
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "443"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "HTTPS"
    priority                                   = 320
    protocol                                   = "Tcp"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
    }, {
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "80"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "HTTP"
    priority                                   = 300
    protocol                                   = "Tcp"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
  }]
  tags = {}
}

# __generated__ by Terraform
resource "azurerm_virtual_network" "main" {
  address_space = ["172.16.0.0/16"]
  bgp_community = null
  dns_servers   = []
  edge_zone     = null

  location                       = "indiasouthcentral"
  name                           = "vnet-indiasouthcentral-2"
  private_endpoint_vnet_policies = "Disabled"
  resource_group_name            = "vehicle-rental-rg"
  tags                           = {}
}

# __generated__ by Terraform from "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkInterfaces/vehicle-rental384|/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkSecurityGroups/vehicle-rental-nsg"
resource "azurerm_network_interface_security_group_association" "main" {
  network_interface_id      = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkInterfaces/vehicle-rental384"
  network_security_group_id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkSecurityGroups/vehicle-rental-nsg"
}

# __generated__ by Terraform from "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg"
resource "azurerm_resource_group" "main" {
  location   = "indiasouthcentral"
  managed_by = null
  name       = "vehicle-rental-rg"
  tags       = {}
}

# __generated__ by Terraform
resource "azurerm_linux_virtual_machine" "main" {
  admin_password                                         = null # sensitive
  admin_username                                         = "azureuser"
  allow_extension_operations                             = true
  availability_set_id                                    = null
  bypass_platform_safety_checks_on_user_schedule_enabled = false
  capacity_reservation_group_id                          = null
  computer_name                                          = "vehicle-rental"
  custom_data                                            = null # sensitive
  dedicated_host_group_id                                = null
  dedicated_host_id                                      = null
  disable_password_authentication                        = true
  disk_controller_type                                   = "SCSI"
  edge_zone                                              = null
  encryption_at_host_enabled                             = false
  eviction_policy                                        = null
  extensions_time_budget                                 = "PT1H30M"
  license_type                                           = null
  location                                               = "indiasouthcentral"
  max_bid_price                                          = -1
  name                                                   = "vehicle-rental"
  network_interface_ids                                  = ["/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkInterfaces/vehicle-rental384"]

  patch_assessment_mode = "ImageDefault"
  patch_mode            = "ImageDefault"

  priority                     = "Regular"
  provision_vm_agent           = true
  proximity_placement_group_id = null
  reboot_setting               = null
  resource_group_name          = "vehicle-rental-rg"
  secure_boot_enabled          = false
  size                         = "Standard_B2als_v2"
  source_image_id              = null
  tags                         = {}
  user_data                    = null
  virtual_machine_scale_set_id = null
  vtpm_enabled                 = false
  zone                         = null
  additional_capabilities {
    hibernation_enabled = false
    ultra_ssd_enabled   = false
  }
  admin_ssh_key {
    public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFfTTB8saThjbiVH+Mo/l4D7HefRmOtJhQzI+LWZ6sLA generated-by-azure"
    username   = "azureuser"
  }
  boot_diagnostics {
    storage_account_uri = null
  }
  os_disk {
    caching                          = "ReadWrite"
    disk_encryption_set_id           = null
    disk_size_gb                     = 30
    name                             = "vehicle-rental_disk1_0990e32d3df440f2a6dbbbec14901433"
    secure_vm_disk_encryption_set_id = null
    security_encryption_type         = null
    storage_account_type             = "Premium_LRS"
    write_accelerator_enabled        = false
  }
  source_image_reference {
    offer     = "ubuntu-24_04-lts"
    publisher = "canonical"
    sku       = "server"
    version   = "latest"
  }
}
