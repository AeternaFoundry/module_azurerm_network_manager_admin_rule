variable "network_manager_admin_rules" {
  description = <<EOT
Map of network_manager_admin_rules, attributes below
Required:
    - action
    - admin_rule_collection_id
    - direction
    - name
    - priority
    - protocol
Optional:
    - description
    - destination_port_ranges
    - source_port_ranges
    - destination (block):
        - address_prefix (required)
        - address_prefix_type (required)
    - source (block):
        - address_prefix (required)
        - address_prefix_type (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    action                   = string
    admin_rule_collection_id = string
    direction                = string
    name                     = string
    priority                 = number
    protocol                 = string
    description              = optional(string)
    destination_port_ranges  = optional(list(string))
    source_port_ranges       = optional(list(string))
    destination = optional(list(object({
      address_prefix      = string
      address_prefix_type = string
    })))
    source = optional(list(object({
      address_prefix      = string
      address_prefix_type = string
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        can(regex("^(/[^/]+/[^/]+)+$", v.admin_rule_collection_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        contains(["Allow", "AlwaysAllow", "Deny"], v.action)
      )
    ])
    error_message = "must be one of: \"Allow\", \"AlwaysAllow\", \"Deny\""
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        contains(["Inbound", "Outbound"], v.direction)
      )
    ])
    error_message = "must be one of: \"Inbound\", \"Outbound\""
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.priority >= 1 && v.priority <= 4096
      )
    ])
    error_message = "must be between 1 and 4096"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        contains(["Ah", "Any", "Esp", "Icmp", "Tcp", "Udp"], v.protocol)
      )
    ])
    error_message = "must be one of: \"Ah\", \"Any\", \"Esp\", \"Icmp\", \"Tcp\", \"Udp\""
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.destination_port_ranges == null || (alltrue([for x in v.destination_port_ranges : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.destination == null || alltrue([for item in v.destination : (length(item.address_prefix) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.destination == null || alltrue([for item in v.destination : (contains(["IPPrefix", "ServiceTag"], item.address_prefix_type))])
      )
    ])
    error_message = "must be one of: \"IPPrefix\", \"ServiceTag\""
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.source_port_ranges == null || (alltrue([for x in v.source_port_ranges : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.source == null || alltrue([for item in v.source : (length(item.address_prefix) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.network_manager_admin_rules : (
        v.source == null || alltrue([for item in v.source : (contains(["IPPrefix", "ServiceTag"], item.address_prefix_type))])
      )
    ])
    error_message = "must be one of: \"IPPrefix\", \"ServiceTag\""
  }
}

