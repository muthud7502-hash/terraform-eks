variable "project" {}
variable "cluster_name" {}
variable "cluster_version" {}
variable "node_instance_type" {}
variable "node_min" {}
variable "node_max" {}
variable "node_desired" {}
variable "public_subnet_ids" { type = list(string) }
variable "private_subnet_ids" { type = list(string) }
