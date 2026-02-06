# One-Command EKS and App Orchestration

This repository provides a modular Infrastructure as Code (IaC) framework to provision a production-ready Amazon EKS cluster and deploy a containerized application in a single execution. It demonstrates advanced DevOps patterns including modular architecture, remote state management, and automated application delivery with AWS Load Balancer integration.

## Architecture Overview

* **Networking**: Custom 3-tier VPC architecture including Public, Private, and Data subnets across multiple Availability Zones for high availability and security.
* **Compute**: Managed EKS Node Groups with OIDC enabled to support fine-grained IAM roles for service accounts (IRSA).
* **State Management**: S3 Remote Backend with DynamoDB table locking to ensure state consistency and prevent concurrent execution conflicts.
* **Application Delivery**: Automated deployment of a scalable Kubernetes application and Service (type: LoadBalancer) via the Terraform Kubernetes provider.



## Prerequisites

Ensure the following tools are installed and configured on your local machine:
* **AWS CLI** (Authenticated with appropriate IAM permissions)
* **Terraform** (v1.0 or higher)
* **kubectl**

## Deployment Procedure

### 1. Backend Initialization
Before executing the primary Terraform stack, you must ensure the existence of an S3 bucket and a DynamoDB table to handle the remote state.
* Create an S3 bucket named `BUCKET-NAME`.
* Create a DynamoDB table named `TABLE-NAME` with a Primary Partition Key named `LockID` (type String).

### 2. Configuration
The project uses a variable-driven approach. You must define your specific environment values before deployment.
* Locate the `terraform.tfvars.example` file in the root directory.
* Create a copy named `terraform.tfvars`.
* Populate the variables with your specific AWS Account ID, desired region, and the URI of your container image stored in Amazon ECR.

### 3. Execution
Initialize the environment and apply the configuration. This single process will handle the creation of the network, the cluster, and the application deployment.
* Run the initialization command to download providers and configure the backend.
* Execute the apply command to build the infrastructure.

## Outputs and Verification

Upon successful completion, Terraform will provide the DNS name of the generated Application Load Balancer. Use this DNS entry to verify that the application is reachable and that traffic is being routed correctly to the Kubernetes pods.

## Resource Cleanup

To prevent unnecessary AWS billing, ensure that all resources are decommissioned when no longer in use. Running the destroy command will remove the application, the EKS cluster, and the associated networking components in the correct dependency order.

---

**Author:** [Vijay Anand M](https://www.linkedin.com/in/vijay-anand-6a3472128)  
**Technical Focus:** Cloud Infrastructure, Kubernetes, and Automation.