\# Terraform Infrastructure with LocalStack



Provisions a fake AWS S3 bucket locally using Terraform and LocalStack.



\## What it does



Creates an S3 bucket in a LocalStack environment (simulated AWS)

using Terraform Infrastructure as Code.



\## Requirements



\- Terraform installed

\- Docker Desktop installed and running

\- LocalStack running on port 4566



\## How to run



\### Step 1: Start LocalStack

docker run -d -p 4566:4566 --name localstack-demo \\

&#x20; -e LOCALSTACK\_AUTH\_TOKEN=your\_token\_here \\

&#x20; localstack/localstack





\### Step 2: Initialize Terraform

terraform init





\### Step 3: Preview changes

terraform plan





\### Step 4: Apply changes

terraform apply -auto-approve





\### Step 5: Destroy when done

terraform destroy -auto-approve





\## Project Structure



\- main.tf → Core infrastructure definition

\- variables.tf → Variable declarations

\- .terraform.lock.hcl → Provider version lock



\## Explaining State



Terraform uses a state file (terraform.tfstate) to track what

infrastructure has already been built. Every time you run

terraform plan or apply, Terraform compares your .tf files

against the state file to calculate what changes are needed.

This prevents resources from being recreated unnecessarily.



\## Explaining Variables



Variables make Terraform configs reusable and flexible.

Instead of hardcoding values like bucket names, variables

let you pass different values for different environments

without changing the core code.



Example:

terraform apply -var="bucket\_name=myprodbucket"

