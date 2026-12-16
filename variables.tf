variable "api_management_workspace_api_version_sets" {
  description = <<EOT
Map of api_management_workspace_api_version_sets, attributes below
Required:
    - api_management_workspace_id
    - display_name
    - name
    - versioning_scheme
Optional:
    - description
    - version_header_name
    - version_query_name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_workspace_id = string
    display_name                = string
    name                        = string
    versioning_scheme           = string
    description                 = optional(string)
    version_header_name         = optional(string)
    version_query_name          = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_api_version_sets : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "The `name` can only contain alphanumeric characters, underscores and dashes up to 80 characters in length."
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_api_version_sets : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_api_version_sets : (
        contains(["Header", "Query", "Segment"], v.versioning_scheme)
      )
    ])
    error_message = "must be one of: \"Header\", \"Query\", \"Segment\""
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_api_version_sets : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_api_version_sets : (
        v.version_header_name == null || (length(v.version_header_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_workspace_api_version_sets : (
        v.version_query_name == null || (length(v.version_query_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

