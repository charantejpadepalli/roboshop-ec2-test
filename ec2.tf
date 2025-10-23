module "catalogue" {
  source = "../terraform-aws-instance"
  ami_id = var.ami_id #"ami-09c813fb71547fc4f"
  sg_ids = var.sg_ids #["sg-007348acaafd7df1b"]
  instance_type = var.instance_type # "t3.micro" 
  tags = var.tags
}

output "public_ip" {
  value = module.catalogue.public_ip
}
output "private_ip" {
  value = module.catalogue.private_ip
}