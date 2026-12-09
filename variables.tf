variable "blueprint_definition_lookup" {
  description = <<EOT
Map of blueprint_definition_lookup, attributes below
Required:
    - name
    - scope_id
Optional:
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name     = string
    scope_id = string
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.blueprint_definition_lookup : (
        can(regex("^[A-Za-z0-9-_]{1,48}$", v.name))
      )
    ])
    error_message = "[from validate.DefinitionName: must match ^[A-Za-z0-9-_]{1,48}$]"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

