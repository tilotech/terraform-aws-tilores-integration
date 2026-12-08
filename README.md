# terraform-aws-tilores-integration

Integrations of a Tilores SaaS instance. With `webhook = true`, a Lambda function reads the entity stream of the instance (SQS or Kinesis) and sends each event to `webhook_entity_stream_url`.
