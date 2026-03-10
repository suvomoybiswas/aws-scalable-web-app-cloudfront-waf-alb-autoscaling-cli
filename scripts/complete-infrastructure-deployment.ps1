# ============================================================
# AWS SCALABLE ECOMMERCE INFRASTRUCTURE DEPLOYMENT
# ============================================================
# Author: Suvo Biswas
# Deployment Method: AWS CLI via PowerShell
#
# This script documents the full step-by-step deployment
# process used to build a scalable cloud architecture.
#
# Services Used
# - VPC
# - Subnets
# - EC2
# - Application Load Balancer
# - Auto Scaling
# - CloudFront CDN
# - AWS WAF
#
# ============================================================



# ============================================================
# STEP 1 — VERIFY AWS CLI INSTALLATION
# ============================================================

# Check installed AWS CLI version

aws --version



# ============================================================
# STEP 2 — CONFIGURE AWS CLI CREDENTIALS
# ============================================================

# Configure AWS credentials for CLI access

aws configure

# Verify authentication with AWS account

aws sts get-caller-identity



# ============================================================
# STEP 3 — CREATE CUSTOM VPC
# ============================================================

# Create a VPC for the application network

aws ec2 create-vpc `
--cidr-block 10.0.0.0/16

# Example returned VPC ID
# vpc-0efdfbba89267fa4e


# Enable DNS support inside VPC

aws ec2 modify-vpc-attribute `
--vpc-id vpc-0efdfbba89267fa4e `
--enable-dns-support


# Enable DNS hostnames for instances

aws ec2 modify-vpc-attribute `
--vpc-id vpc-0efdfbba89267fa4e `
--enable-dns-hostnames



# ============================================================
# STEP 4 — CREATE PUBLIC SUBNETS
# ============================================================

# Attempted command with incorrect AZ (troubleshooting case)

# aws ec2 create-subnet --vpc-id vpc-0efdfbba89267fa4e `
# --cidr-block 10.0.1.0/24 `
# --availability-zone is-west-2a

# Error received:
# InvalidParameterValue: availabilityZone invalid


# Correct command using valid Availability Zone

aws ec2 create-subnet `
--vpc-id vpc-0efdfbba89267fa4e `
--cidr-block 10.0.1.0/24 `
--availability-zone us-west-2a



# Create second public subnet for high availability

aws ec2 create-subnet `
--vpc-id vpc-0efdfbba89267fa4e `
--cidr-block 10.0.2.0/24 `
--availability-zone us-west-2b



# ============================================================
# STEP 5 — POWERSHELL COMMAND SYNTAX TROUBLESHOOTING
# ============================================================

# Issue encountered:
# Using "\" for multi-line commands caused errors.

# Example incorrect syntax

# aws ec2 create-subnet \

# PowerShell requires backtick instead:

# Correct syntax

# aws ec2 create-subnet `
# --vpc-id vpc-id


# Lesson:
# PowerShell multiline character = ` (backtick)
# Bash multiline character = \



# ============================================================
# STEP 6 — VERIFY LOAD BALANCER DNS
# ============================================================

# Retrieve ALB DNS name for CloudFront origin

aws elbv2 describe-load-balancers `
--names ecommerce-alb `
--query "LoadBalancers[0].DNSName"


# Store ALB DNS in variable

$ALB_DNS="ecommerce-alb-524223466.us-west-2.elb.amazonaws.com"



# ============================================================
# STEP 7 — CREATE CLOUDFRONT DISTRIBUTION
# ============================================================

# CloudFront configuration stored in:

# cloudfront.json

# First attempt failed due to missing field.

# Error encountered:

# Missing required parameter in DistributionConfig: "Comment"


# Fix:
# Added "Comment" field in cloudfront.json configuration file


aws cloudfront create-distribution `
--distribution-config file://cloudfront.json



# ============================================================
# STEP 8 — IAM PERMISSION TROUBLESHOOTING
# ============================================================

# Error encountered:

# AccessDenied when calling CreateDistribution

# Cause:
# IAM user did not have permission for CloudFront


# Required permission added:

# cloudfront:CreateDistribution


# After updating IAM policy,
# CloudFront distribution was successfully created.



# ============================================================
# STEP 9 — SUCCESSFUL CLOUDFRONT DEPLOYMENT
# ============================================================

# CloudFront Distribution Created

# Example output:

# Distribution ID:
# EVNA72FP1NLSA

# CloudFront Domain:

# d2bufnb384sh7q.cloudfront.net


# Traffic Flow

# User
#   ↓
# CloudFront CDN
#   ↓
# Application Load Balancer
#   ↓
# EC2 Auto Scaling Group



# ============================================================
# DEPLOYMENT COMPLETE
# ============================================================

# Infrastructure successfully deployed using
# AWS CLI commands executed via PowerShell.

# This script documents the exact command flow used
# to build the scalable architecture.