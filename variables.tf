variable "system_center_virtual_machine_manager_inventory_items_lookup" {
  description = <<EOT
Map of system_center_virtual_machine_manager_inventory_items_lookup, attributes below
Required:
    - inventory_type
    - system_center_virtual_machine_manager_server_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    inventory_type                                  = string
    system_center_virtual_machine_manager_server_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.system_center_virtual_machine_manager_inventory_items_lookup : (
        contains(["Cloud", "VirtualMachine", "VirtualMachineTemplate", "VirtualNetwork"], v.inventory_type)
      )
    ])
    error_message = "must be one of: \"Cloud\", \"VirtualMachine\", \"VirtualMachineTemplate\", \"VirtualNetwork\""
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

