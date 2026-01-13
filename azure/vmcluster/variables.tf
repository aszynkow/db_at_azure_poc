
# File : variables.tf  
# Common

variable "env_specific_config" {
  type        = string
  description = "../config/environment.json"
}

variable "newrelickey" {
  type        = string
  description = "(secret) Newrelic product key"
  default     = "testkey"
}

# ## Mandatory to randomise naming for resource group, exadata infra and vmcluster
variable "random_suffix_length" {
  type = number
  default = 1
}

# ## Time to wait after deletion of Exadata Infra before creating VM Cluster
variable "destroy_duration" {
  type    = string
  default = "10m"
} 


