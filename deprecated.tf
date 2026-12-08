# Deprecated and unused: the Snowflake integration was removed. These variables
# and outputs stay only so that configurations that still set or read them keep
# working. They will be removed in a later major version.

# tflint-ignore: terraform_unused_declarations
variable "core_config_layer_arn" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "core_entity_bucket_arn" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "core_execution_plan_bucket_arn" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "core_scavenger_dead_letter_queue_arn" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "core_scavenger_dead_letter_queue_id" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "core_environment_variables" {
  type        = map(string)
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "core_policy_arn" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = null
}

# tflint-ignore: terraform_unused_declarations
variable "scavenger_version" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = "v0"
}

# tflint-ignore: terraform_unused_declarations
variable "snowflake" {
  type        = bool
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = false
}

# tflint-ignore: terraform_unused_declarations
variable "snowflake_iam_user_arn" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = ""
}

# tflint-ignore: terraform_unused_declarations
variable "snowflake_external_id" {
  type        = string
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = ""
}

# tflint-ignore: terraform_unused_declarations
variable "snowflake_ingest_concurrency" {
  type        = number
  description = "DEPRECATED and unused. The Snowflake integration was removed, so this setting has no effect. It is kept only so that configurations that still set it keep working, and will be removed in a later major version."
  default     = -1
}

output "api_url" {
  value       = ""
  description = "DEPRECATED and always empty. The Snowflake integration was removed. The output is kept only so that configurations that still read it keep working, and will be removed in a later major version."
}

output "snowflake_api_access_role_arn" {
  value       = ""
  description = "DEPRECATED and always empty. The Snowflake integration was removed. The output is kept only so that configurations that still read it keep working, and will be removed in a later major version."
}
