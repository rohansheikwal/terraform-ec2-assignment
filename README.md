# Terraform Basic Assignment (AWS)

This project provisions one EC2 instance on AWS using Terraform.

## Objective

Learn Terraform basics including:

- `terraform init`
- `terraform plan`
- `terraform apply`

## Resources Created

- AWS EC2 instance in region `ap-south-1`
- Amazon Linux AMI: `ami-0f58b397bc5c1f2e8`
- Instance type: `t2.micro`
- Tag: `Name = Terraform-Student-Instance`

## Project Files

- `main.tf` - provider and EC2 resource configuration
- `outputs.tf` - output value for public IP
- `README.md` - setup and usage instructions

## Prerequisites

1. Install Terraform (v1.0+)
2. Configure AWS credentials in your environment (for example with `aws configure`)
3. Ensure your AWS user has permissions to create EC2 instances

## Commands

Run these from the project folder:

```bash
terraform init
terraform plan
terraform apply
```

When prompted during `terraform apply`, type `yes` to confirm.

## Output

After apply completes, Terraform prints:

- `instance_public_ip` - public IP of the created EC2 instance

## Cleanup (Recommended)

To avoid AWS charges, destroy resources after testing:

```bash
terraform destroy
```

## Submission

1. Push all Terraform files and README to your GitHub repository
2. Submit only the GitHub repository link
