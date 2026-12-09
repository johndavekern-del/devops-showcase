
terraform {
  required_version = ">= 1.6.0"

  required_providers {
    proxmox = {
      source  = "bpg/proxmox"
      version = "~> 0.66"
    }
  }
}

variable "proxmox_endpoint" {
  type = string
}

variable "proxmox_api_token" {
  type      = string
  sensitive = true
}

variable "proxmox_node" {
  type    = string
  default = "B2C-DevOps-Inter-Bootcamp-SEP26-group-3"
}

variable "template_vm_id" {
  type = number
}

variable "ssh_public_key" {
  type = string
}

provider "proxmox" {
  endpoint  = var.proxmox_endpoint
  api_token = var.proxmox_api_token
  insecure  = true
}

resource "proxmox_virtual_environment_vm" "showcase_vm" {
  name      = "devops-showcase-vm"
  node_name = var.proxmox_node

  clone {
    vm_id = var.template_vm_id
    full  = true
  }

  cpu {
    cores = 2
    type  = "x86-64-v2-AES"
  }

  memory {
    dedicated = 2048
  }

  network_device {
    bridge = "vmbr0"
  }

  initialization {
    ip_config {
      ipv4 {
        address = "dhcp"
      }
      ipv6 {
        address = "dhcp"
      }
    }
    user_account {
      username = "jdk"
      keys     = [var.ssh_public_key]
    }
  }
}

output "vm_ipv6" {
  value = proxmox_virtual_environment_vm.showcase_vm.ipv6_addresses[1][0]
}
