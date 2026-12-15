import {
  to = azurerm_resource_group.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg"
}

import {
  to = azurerm_linux_virtual_machine.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Compute/virtualMachines/vehicle-rental"
}

import {
  to = azurerm_virtual_network.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/virtualNetworks/vnet-indiasouthcentral-2"
}

import {
  to = azurerm_subnet.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/virtualNetworks/vnet-indiasouthcentral-2/subnets/snet-indiasouthcentral-1"
}

import {
  to = azurerm_network_interface.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkInterfaces/vehicle-rental384"
}

import {
  to = azurerm_network_security_group.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkSecurityGroups/vehicle-rental-nsg"
}

import {
  to = azurerm_public_ip.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/publicIPAddresses/vehicle-rental-ip"
}

import {
  to = azurerm_network_interface_security_group_association.main
  id = "/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkInterfaces/vehicle-rental384|/subscriptions/d2aea672-1a8a-49c9-98ea-19cb887d52b8/resourceGroups/vehicle-rental-rg/providers/Microsoft.Network/networkSecurityGroups/vehicle-rental-nsg"
}
