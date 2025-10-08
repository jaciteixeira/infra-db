
# variables.tf
variable "cluster_name" {
  type        = string
  default     = "techchallenge-eks"
}

variable "region" {
  default = "sa-east-1"
}