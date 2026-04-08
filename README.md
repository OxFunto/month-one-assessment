# Month One Assessment - AWS Infrastructure with Terraform

This project involved creating Terraform configurations to provision the following AWS infrastructure; a VPC, public/private subnets, NAT gateways, EC2 instances, and an
Application Load Balancer.

# What you need before starting
- Terraform installed
- AWS CLI installed and configured
- An AWS key pair in us-east-1

# How to run it

Copy the example variables file and fill in your details:
   cp terraform.tfvars.example terraform.tfvars

Then run:
   terraform init
   terraform plan
   terraform apply

When it finishes, Terraform will print three outputs:
- The VPC ID
- The ALB DNS name (paste this in your browser to see the web servers)
- The bastion public IP (use this to SSH in)

# SSH into the servers

Into the bastion:
   ssh -i ~/.ssh/your-key.pem ec2-user@<bastion_public_ip>

From the bastion into any private server:
   ssh -i ~/.ssh/your-key.pem ec2-user@<private_ip>

# To tear it all down

   terraform destroy

