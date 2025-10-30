# Configure AWS SDK region from ENV. Credentials are resolved by the AWS SDK
# via environment variables, shared credentials file, or instance profile.

Aws.config.update(
  region: ENV["AWS_REGION"] || ENV["AWS_DEFAULT_REGION"] || "us-east-1"
)


