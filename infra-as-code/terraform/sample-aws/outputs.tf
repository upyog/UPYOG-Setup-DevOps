output "vpc_id" {
  value = module.network.vpc_id
}

output "private_subnets" {
  value = module.network.private_subnets
}

output "public_subnets" {
  value = module.network.public_subnets
}


output "cluster_endpoint" {
  description = "Endpoint for EKS control plane."
  value       = module.eks.cluster_endpoint
}

output "kubectl_config" {
  description = "Kubeconfig for the EKS cluster using the AWS CLI exec credential plugin."
  value = yamlencode({
    apiVersion = "v1"
    clusters = [{
      cluster = {
        "certificate-authority-data" = module.eks.cluster_certificate_authority_data
        server                       = module.eks.cluster_endpoint
      }
      name = module.eks.cluster_name
    }]
    contexts = [{
      context = {
        cluster = module.eks.cluster_name
        user    = module.eks.cluster_name
      }
      name = module.eks.cluster_name
    }]
    "current-context" = module.eks.cluster_name
    kind               = "Config"
    users = [{
      name = module.eks.cluster_name
      user = {
        exec = {
          apiVersion = "client.authentication.k8s.io/v1beta1"
          command    = "aws"
          args       = ["eks", "get-token", "--cluster-name", module.eks.cluster_name]
        }
      }
    }]
  })
}


output "es_master_volume_ids" {
  value = "${module.es-master.volume_ids}"
}

output "es_data_volume_ids" {
  value = "${module.es-data-v1.volume_ids}"
}

/* Zookeeper output is disabled because Kafka is configured to use KRaft.
output "zookeeper_volume_ids" {
  value = "${module.zookeeper.volume_ids}"
}
*/

output "kafka_vol_ids" {
  value = "${module.kafka.volume_ids}"
}

output "db_instance_endpoint" {
  value = var.create_rds ? module.db[0].db_instance_endpoint : null
}


output "db_instance_name" {
  description = "The database name"
  value       = var.create_rds ? module.db[0].db_instance_name : null
}

output "db_instance_username" {
  description = "The master username for the database"
  value       = var.create_rds ? module.db[0].db_instance_username : null
  sensitive   = true
}

output "db_instance_port" {
  description = "The database port"
  value       = var.create_rds ? module.db[0].db_instance_port : null
}

output "zone" {
  value = var.availability_zones
}

output "worker_security_group_id" {
  description = "The security group id of worker nodes"
  value       = module.eks.node_security_group_id
}
