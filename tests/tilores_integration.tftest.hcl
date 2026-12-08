# Plans the module as Tilores SaaS uses it (the webhook on an entity stream),
# with the AWS provider mocked, so the test needs no AWS access. Run with
# `terraform init && terraform test`.

mock_provider "aws" {
  # The provider checks policy JSON even when it is mocked.
  mock_data "aws_iam_policy_document" {
    defaults = {
      json = "{\"Version\":\"2012-10-17\",\"Statement\":[]}"
    }
  }
}

variables {
  resource_prefix           = "test"
  webhook                   = true
  webhook_entity_stream_arn = "arn:aws:sqs:eu-central-1:123456789012:test-tilores-entity-stream"
  webhook_entity_stream_url = "https://example.com/webhook"
}

run "webhook_on_sqs_plans" {
  command = plan

  assert {
    condition     = length(module.lambda_webhook_entity_stream) == 1
    error_message = "With the webhook, the module creates the webhook function."
  }

  assert {
    condition     = length(local.entity_stream_event_source_mapping) == 1 && contains(keys(local.entity_stream_event_source_mapping), "sqs")
    error_message = "An SQS entity stream must be read through one SQS event source mapping."
  }

  assert {
    condition = alltrue([
      for s in data.aws_iam_policy_document.lambda_webhook_entity_stream.statement :
      s.resources == toset(["arn:aws:sqs:eu-central-1:123456789012:test-tilores-entity-stream"])
      if anytrue([for a in s.actions : startswith(a, "sqs:")])
    ])
    error_message = "The webhook function may only use the entity stream it reads from."
  }
}

run "webhook_on_kinesis_plans" {
  command = plan

  variables {
    webhook_entity_stream_arn                 = "arn:aws:kinesis:eu-central-1:123456789012:stream/test-tilores-entity-stream"
    webhook_entity_stream_parallelization_sqs = 0
  }

  assert {
    condition     = length(local.entity_stream_event_source_mapping) == 1 && contains(keys(local.entity_stream_event_source_mapping), "kinesis")
    error_message = "A Kinesis entity stream must be read through one Kinesis event source mapping."
  }
}

run "without_webhook_plans_nothing" {
  command = plan

  variables {
    webhook = false
  }

  assert {
    condition     = length(module.lambda_webhook_entity_stream) == 0 && length(aws_iam_policy.lambda_webhook_entity_stream) == 0 && length(data.aws_s3_object.webhook_entity_stream_artifact) == 0
    error_message = "Without the webhook, the module creates nothing."
  }
}

run "deprecated_snowflake_inputs_are_accepted" {
  command = plan

  # The arguments that callers of earlier versions pass, such as
  # tilores-saas-deployment.
  variables {
    snowflake                            = true
    snowflake_ingest_concurrency         = 1
    core_config_layer_arn                = "arn:aws:lambda:eu-central-1:123456789012:layer:test-tilores-rule-config:1"
    core_entity_bucket_arn               = "arn:aws:s3:::test-tilores-entity"
    core_execution_plan_bucket_arn       = "arn:aws:s3:::test-tilores-execution-plan"
    core_scavenger_dead_letter_queue_arn = "arn:aws:sqs:eu-central-1:123456789012:test-tilores-scavenger-dead-letter-queue"
    core_scavenger_dead_letter_queue_id  = "https://sqs.eu-central-1.amazonaws.com/123456789012/test-tilores-scavenger-dead-letter-queue"
    core_environment_variables           = { RULE_CONFIG = "/opt/rule-config.json" }
    core_policy_arn                      = "arn:aws:iam::123456789012:policy/test-tilores-lambda-core"
  }

  assert {
    condition     = output.api_url == "" && output.snowflake_api_access_role_arn == ""
    error_message = "The deprecated outputs must stay empty."
  }

  assert {
    condition     = length(module.lambda_webhook_entity_stream) == 1
    error_message = "The deprecated inputs must not change the webhook."
  }
}
