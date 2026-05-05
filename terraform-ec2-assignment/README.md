# Terraform AWS EC2 Assignment

## Objective
Learn Terraform basics including `init`, `plan`, `apply`, and creating AWS resources using Infrastructure as Code (IaC).

---

## Project Structure

```
terraform-ec2-assignment/
├── main.tf            # Provider & EC2 resource configuration
├── variables.tf       # Input variable declarations
├── terraform.tfvars   # Variable values
├── outputs.tf         # Output value declarations
└── README.md          # This file
```

---

## Resources Created

| Resource       | Type             | Details                          |
|----------------|------------------|----------------------------------|
| EC2 Instance   | `aws_instance`   | Amazon Linux, `t2.micro`        |
| Region         | `ap-south-1`     | Mumbai, India                    |
| AMI            | Amazon Linux 2   | `ami-0f58b397bc5c1f2e8`         |
| Tag            | Name             | `Terraform-Student-Instance`     |

---

## Prerequisites

1. **AWS CLI** installed and configured:
   ```bash
   aws configure
   ```
   Enter your:
   - AWS Access Key ID
   - AWS Secret Access Key
   - Default region: `ap-south-1`
   - Default output format: `json`

2. **Terraform** installed — [Download here](https://developer.hashicorp.com/terraform/install)

---

## Steps & Commands

### Step 1 — Initialize Terraform
Downloads the required AWS provider plugin.
```bash
terraform init
```

**Expected Output:**
```
Initializing the backend...
Initializing provider plugins...
- Finding hashicorp/aws versions matching "~> 5.0"...
- Installing hashicorp/aws v5.x.x...

Terraform has been successfully initialized!
```

---

### Step 2 — Preview Changes (Plan)
Shows what Terraform **will** create/modify/destroy before applying.
```bash
terraform plan
```

**Expected Output:**
```
Terraform will perform the following actions:

  # aws_instance.my_instance will be created
  + resource "aws_instance" "my_instance" {
      + ami           = "ami-0f58b397bc5c1f2e8"
      + instance_type = "t2.micro"
      + tags          = {
          + "Name" = "Terraform-Student-Instance"
        }
      ...
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

---

### Step 3 — Apply (Create Resources)
Creates the actual AWS infrastructure.
```bash
terraform apply
```
> Type `yes` when prompted to confirm.

**Expected Output:**
```
aws_instance.my_instance: Creating...
aws_instance.my_instance: Still creating... [10s elapsed]
aws_instance.my_instance: Creation complete after 32s

Apply complete! Resources: 1 added, 0 changed, 0 destroyed.

Outputs:
instance_public_ip = "x.x.x.x"
instance_id        = "i-0xxxxxxxxxxxxxxxxx"
```

---

### Step 4 — View Outputs (Optional)
```bash
terraform output
```

---

### Step 5 — Destroy Resources (Cleanup)
Removes all resources created by this configuration.
```bash
terraform destroy
```
> Type `yes` when prompted. ⚠️ This will **delete** the EC2 instance.

---

## Configuration Details

### `main.tf`
```hcl
provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "my_instance" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t2.micro"

  tags = {
    Name = "Terraform-Student-Instance"
  }
}

output "instance_public_ip" {
  value = aws_instance.my_instance.public_ip
}
```

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| `No valid credential sources found` | Run `aws configure` and enter valid credentials |
| `Error: InvalidAMIID.NotFound` | Confirm the AMI ID exists in `ap-south-1` region |
| `Error: UnauthorizedOperation` | Ensure your IAM user has `AmazonEC2FullAccess` permissions |
| `terraform: command not found` | Add Terraform to your system PATH |

---

## Author
**Student Name** — Terraform Basics Assignment  
Region: `ap-south-1` (Mumbai)  
Instance Type: `t2.micro` (Free Tier Eligible)
