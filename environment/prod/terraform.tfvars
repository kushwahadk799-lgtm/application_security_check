resource_groups = {
  "rg1" = {
    name     = "rg-nextops-dev"
    location = "indonesia central"
  }
}

virtual_networks = {
  "vnet1" = {
    vnet_name                = "vnet-nextops-dev"
    vnet_location            = "indonesia central"
    vnet_resource_group_name = "rg-nextops-dev"
    address_space            = ["10.0.0.0/16"]
  }
}

subnets = {
  "subnet1" = {
    subnet_name          = "subnet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  "pip1" = {
    name                = "pip-nextops-dev"
    resource_group_name = "rg-nextops-dev"
    location            = "indonesia central"
  }
}

nsg = {
  "nsg1" = {
    name                = "nsg-nextops-dev"
    location            = "indonesia central"
    resource_group_name = "rg-nextops-dev"
  }
}

nsg_association = {
  "nsg_assoc1" = {
    subnet_name          = "subnet-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    resource_group_name  = "rg-nextops-dev"
    nsg_name             = "nsg-nextops-dev"
  }
}

nic = {
  "nic1" = {
    name                 = "nic-nextops-dev"
    location             = "indonesia central"
    resource_group_name  = "rg-nextops-dev"
    subnet_name          = "subnet-nextops-dev"
    virtual_network_name = "vnet-nextops-dev"
    public_ip_name       = "pip-nextops-dev"
  }
}

linux_vm = {
  "linux_vm1" = {
    name                = "linux-vm-nextops-dev"
    location            = "indonesia central"
    resource_group_name = "rg-nextops-dev"
    nic_name            = "nic-nextops-dev"
    vm_size             = "Standard_D2s_v5"
    admin_username      = "testadmin"
    admin_password      = "Password1234!"
  }
}

