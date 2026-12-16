output "api_management_workspace_api_version_sets_id" {
  description = "Map of id values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no id are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.id if v.id != null && length(v.id) > 0 }
}
output "api_management_workspace_api_version_sets_api_management_workspace_id" {
  description = "Map of api_management_workspace_id values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no api_management_workspace_id are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.api_management_workspace_id if v.api_management_workspace_id != null && length(v.api_management_workspace_id) > 0 }
}
output "api_management_workspace_api_version_sets_description" {
  description = "Map of description values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no description are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.description if v.description != null && length(v.description) > 0 }
}
output "api_management_workspace_api_version_sets_display_name" {
  description = "Map of display_name values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no display_name are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.display_name if v.display_name != null && length(v.display_name) > 0 }
}
output "api_management_workspace_api_version_sets_name" {
  description = "Map of name values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no name are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.name if v.name != null && length(v.name) > 0 }
}
output "api_management_workspace_api_version_sets_version_header_name" {
  description = "Map of version_header_name values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no version_header_name are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.version_header_name if v.version_header_name != null && length(v.version_header_name) > 0 }
}
output "api_management_workspace_api_version_sets_version_query_name" {
  description = "Map of version_query_name values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no version_query_name are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.version_query_name if v.version_query_name != null && length(v.version_query_name) > 0 }
}
output "api_management_workspace_api_version_sets_versioning_scheme" {
  description = "Map of versioning_scheme values across all api_management_workspace_api_version_sets, keyed the same as var.api_management_workspace_api_version_sets except keys with no versioning_scheme are omitted"
  value       = { for k, v in azurerm_api_management_workspace_api_version_set.api_management_workspace_api_version_sets : k => v.versioning_scheme if v.versioning_scheme != null && length(v.versioning_scheme) > 0 }
}

