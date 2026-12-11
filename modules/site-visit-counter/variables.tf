variable "name" {
  description = "Name prefix for visit counter resources."
  type        = string
}

variable "counter_id" {
  description = "DynamoDB partition key value for the site counter."
  type        = string
  default     = "site"
}

variable "allowed_origins" {
  description = "Origins allowed to call the counter API. Use the site URL in production."
  type        = list(string)
  default     = ["*"]
}

variable "log_retention_days" {
  description = "CloudWatch log retention for the Lambda function."
  type        = number
  default     = 14
}

variable "tags" {
  description = "Tags to apply."
  type        = map(string)
  default     = {}
}

variable "throttling" {
  description = "Optional GET /count throttle shared across clients. API Gateway applies these targets on a best-effort basis."
  type = object({
    rate_limit  = number
    burst_limit = number
  })
  default = null

  validation {
    condition = var.throttling == null ? true : (
      var.throttling.rate_limit > 0 &&
      var.throttling.burst_limit >= 1 &&
      floor(var.throttling.burst_limit) == var.throttling.burst_limit
    )
    error_message = "The rate limit must be positive and the burst limit must be a positive integer."
  }
}
