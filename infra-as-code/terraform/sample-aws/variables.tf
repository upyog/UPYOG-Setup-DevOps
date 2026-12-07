#
# Variables Configuration. Check for REPLACE to substitute custom values. Check the description of each
# tag for more information
#

variable "cluster_name" {
  description = "Name of the Kubernetes cluster"
  default = "cluster137"
}

variable "vpc_cidr_block" {
  description = "CIDR block"
  default = "192.168.0.0/16"
}


variable "network_availability_zones" {
  description = "Configure availability zones configuration for VPC. Leave as default for India. Recommendation is to have subnets in at least two availability zones"
  default = ["ap-south-1b", "ap-south-1a"] #REPLACE IF NEEDED
}

variable "availability_zones" {
  description = "Amazon EKS runs and scales the Kubernetes control plane across multiple AWS Availability Zones to ensure high availability. Specify a comma separated list to have a cluster spanning multiple zones. Note that this will have cost implications"
  default = ["ap-south-1b"] #REPLACE IF NEEDED
}

variable "kubernetes_version" {
  description = "kubernetes version"
  default = "1.37"
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "Trusted IPv4 CIDRs allowed to access the EKS public API endpoint"
  type        = list(string)
}

variable "create_rds" {
  description = "Whether to create the RDS database and its worker access rule"
  type        = bool
  default     = true
}

variable "instance_type" {
  description = "eGov recommended below instance type as a default"
  default = "r5ad.large"
}

variable "override_instance_types" {
  description = "Arry of instance types for SPOT instances"
  default = ["r5a.large", "r5ad.large", "r5d.large", "m4.xlarge"]
  
}

variable "number_of_worker_nodes" {
  description = "eGov recommended below worker node counts as default"
  default = "3" #REPLACE IF NEEDED
}

variable "ssh_key_name" {
  description = "ssh key name, not required if your using spot instance types"
  default = ""
}


variable "db_name" {
  description = "RDS DB name. Make sure there are no hyphens or other special characters in the DB name. Else, DB creation will fail"
  default = "demo"
}

variable "db_username" {
  description = "RDS database user name"
  default = "demo"
}

variable "db_password" {
  description = "RDS database password; required when create_rds is true"
  type        = string
  sensitive   = true
  default     = null
  validation {
    condition     = !var.create_rds || try(length(var.db_password) >= 8, false)
    error_message = "Set db_password to at least 8 characters when create_rds is true."
  }
}

variable "public_key" {
  default = ""
  description = "ssh key"
}

## change ssh key_name eg. digit-quickstart_your-name



