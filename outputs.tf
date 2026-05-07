output "vpc_id" {
  value = module.vpc.vpc_id
}

output "subnet_id" {
  value = module.vpc.subnet_id
}

output "route_table_id" {
  value = module.vpc.route_table_id
}

output "internet_gateway_id" {
  value = module.vpc.internet_gateway_id
}

output "public_ip" {
  value = module.ec2.public_ip
}

output "instance_id" {
  value = module.ec2.instance_id
}

output "bucket_name" {
  value = module.s3.bucket_name
}

output "db_endpoint" {
  value = module.rds.db_endpoint
}

output "db_instance_id" {
  value = module.rds.db_instance_id
}