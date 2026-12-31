resource_groups = {
  "rg1" = {
    name     = "rg-phinolops-dev"
    location = "indonesia central"
  }
}

virtual_networks = {
  "vnet1" = {
    name                = "vnet-phinolops-dev"
    location            = "indonesia central"
    resource_group_name = "rg-phinolops-dev"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  "subnet1" = {
    name                 = "subnet-phinolops-dev"
    resource_group_name  = "rg-phinolops-dev"
    virtual_network_name = "vnet-phinolops-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  "pip1" = {
    name                = "pip-phinolops-dev"
    resource_group_name = "rg-phinolops-dev"
    location            = "indonesia central"
  }
}

nsg = {
  "nsg1" = {
    name                = "nsg-phinolops-dev"
    location            = "indonesia central"
    resource_group_name = "rg-phinolops-dev"
  }
}

nsg_association = {
  "nsg_assoc1" = {
    subnet_name          = "subnet-phinolops-dev"
    virtual_network_name = "vnet-phinolops-dev"
    resource_group_name  = "rg-phinolops-dev"
    nsg_name             = "nsg-phinolops-dev"
  }
}

nic = {
  "nic1" = {
    name                 = "nic-phinolops-dev"
    location             = "indonesia central"
    resource_group_name  = "rg-phinolops-dev"
    subnet_name          = "subnet-phinolops-dev"
    virtual_network_name = "vnet-phinolops-dev"
    public_ip_name       = "pip-phinolops-dev"
  }
}

linux_vm = {
  "linux_vm1" = {
    name                = "linux-vm-phinolops-dev"
    location            = "indonesia central"
    resource_group_name = "rg-phinolops-dev"
    nic_name            = "nic-phinolops-dev"
    vm_size             = "Standard_D2s_v5"
    admin_username      = "testadmin"
    admin_password      = "Password1234!"
  }
}

