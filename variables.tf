variable "spring_cloud_elastic_application_performance_monitorings" {
  description = <<EOT
Map of spring_cloud_elastic_application_performance_monitorings, attributes below
Required:
    - application_packages
    - name
    - server_url
    - service_name
    - spring_cloud_service_id
Optional:
    - globally_enabled
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    application_packages    = list(string)
    name                    = string
    server_url              = string
    service_name            = string
    spring_cloud_service_id = string
    globally_enabled        = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_elastic_application_performance_monitorings : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_elastic_application_performance_monitorings : (
        alltrue([for x in v.application_packages : length(x) > 0])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_elastic_application_performance_monitorings : (
        length(v.service_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_elastic_application_performance_monitorings : (
        length(v.server_url) > 0
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

