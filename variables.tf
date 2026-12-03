variable "automation_connection_classic_certificates" {
  description = <<EOT
Map of automation_connection_classic_certificates, attributes below
Required:
    - automation_account_name
    - certificate_asset_name
    - name
    - resource_group_name
    - subscription_id
    - subscription_name
Optional:
    - description
EOT

  type = map(object({
    automation_account_name = string
    certificate_asset_name  = string
    name                    = string
    resource_group_name     = string
    subscription_id         = string
    subscription_name       = string
    description             = optional(string)
  }))
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        can(regex("^[\\w\\-]{1,128}$", v.name))
      )
    ])
    error_message = "contain only letters, numbers hyphens and underscore. The value must be between 1 and 128 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        can(regex("^[0-9a-zA-Z][-0-9a-zA-Z]{4,48}[0-9a-zA-Z]$", v.automation_account_name))
      )
    ])
    error_message = "The account name must start with a letter or number.  The account name can contain letters, numbers, and dashes. The final character must be a letter or a number. The account name length must be from 6 to 50 characters."
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.subscription_id))
      )
    ])
    error_message = "must be a valid UUID"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        length(v.subscription_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.automation_connection_classic_certificates : (
        length(v.certificate_asset_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

