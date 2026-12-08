locals {
  webhook_entity_stream_artifact_key = format("tilotech/tilores-core/%s/integration-webhook-entity-stream.zip", var.core_version)
}

data "aws_region" "current" {}

data "aws_s3_object" "webhook_entity_stream_artifact" {
  count = var.webhook ? 1 : 0

  bucket = local.artifacts_bucket
  key    = local.webhook_entity_stream_artifact_key
}
