variable "networkmanager_link_associations" {
  description = <<EOT
Map of networkmanager_link_associations, attributes below
Required:
    - device_id
    - global_network_id
    - link_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    device_id         = string
    global_network_id = string
    link_id           = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

