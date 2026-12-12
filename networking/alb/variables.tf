variable "subnet_ids" {
  description = "The IDs of the subnets to use for the ALB"
  type        = list(string)
}

variable "alb_name" {
  description = "The name to use for this ALB"
  type        = string
}
