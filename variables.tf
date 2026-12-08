variable "resource_prefix" {
  type        = string
  description = "The text every created resource will be prefixed with."
}

variable "core_version" {
  type        = string
  description = "The version of tilores core, e.g. v0-1-0 , v0 or latest"
  default     = "v0"
}

variable "webhook" {
  type        = bool
  description = "Defines whether to create webhook integration resources"
  default     = false
}

variable "webhook_entity_stream_parallelization_sqs" {
  type        = number
  description = "This value configures how many lambda consumers are listening on sqs entity stream queue. (Between 2 and 1000, default is 10, 0 if source is kinesis)"
  default     = 10
}

variable "webhook_entity_stream_url" {
  type        = string
  description = "The entity stream webhook URL"
  default     = ""
}

variable "webhook_entity_stream_arn" {
  type        = string
  description = "The entity stream ARN, could be SQS or Kinesis"
  default     = ""
}

locals {
  prefix           = format("%s-tilores", var.resource_prefix)
  artifacts_bucket = format("tilotech-artifacts-%s", data.aws_region.current.region)
}
