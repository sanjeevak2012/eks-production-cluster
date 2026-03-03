Production-Grade Amazon EKS Cluster with Auto Scaling & ALB Ingress
📌 Overview

This project demonstrates the design and deployment of a production-ready Kubernetes infrastructure on AWS using:

Terraform for Infrastructure as Code

Amazon Elastic Kubernetes Service for managed Kubernetes

AWS Load Balancer Controller for ALB-based ingress

Horizontal Pod Autoscaler (HPA)

Cluster Autoscaler for node-level scaling

The system supports both application-level and infrastructure-level elasticity.

🧱 Architecture
Infrastructure Layer

Custom VPC (public + private subnets)

NAT Gateway

Route tables

Managed EKS cluster

Managed node group (private workers)

Remote Terraform state (S3 + DynamoDB)

Kubernetes Layer

Deployment (nginx test app)

ClusterIP Service

ALB Ingress (internet-facing)

Metrics Server

Horizontal Pod Autoscaler

Cluster Autoscaler (EC2 scaling)

🔄 Scaling Design
Application-Level Scaling

HPA monitors CPU utilization

Scales pods between 2–6 replicas

Automatically scales down when load reduces

Infrastructure-Level Scaling

Cluster Autoscaler monitors unschedulable pods

Increases node group desired capacity

Launches new EC2 instances dynamically

Scales down unused nodes

🔐 Security

Private worker nodes (no public IPs)

ALB is the only public entry point

IAM Roles for Service Accounts (IRSA)

Least privilege IAM policies

Remote state locking with DynamoDB

🧪 Load Test Validation

Under CPU load:

Pods scaled from 2 → 6 replicas

Node group scaled up when capacity exceeded

System stabilized when load dropped

Demonstrates full elastic cloud-native behavior.

🎯 Key Learnings

Kubernetes scheduling and resource requests

HPA internals and CPU-based scaling

Cluster Autoscaler logic

IRSA and AWS IAM integration

Terraform modular multi-environment setup

Production networking best practices

🏆 Outcome

Built a fully automated, production-style Kubernetes platform capable of:

Secure workload deployment

Dynamic horizontal scaling

Automatic infrastructure scaling

Internet-facing ALB routing

Declarative infrastructure provisioning