SM Connection Failure Troubleshooting

One of the most challenging issues during the project was establishing a successful connection to EC2 instances using **AWS Systems Manager Session Manager (SSM)**.

The EC2 instances repeatedly failed to connect through SSM.

This issue required troubleshooting across multiple AWS components including IAM roles, networking configuration, and SSM agent status.

---

# Problem

The EC2 instances were not appearing in **Session Manager** and attempts to start a session failed.

Symptoms included:

- EC2 instance not listed in Systems Manager
- Session Manager connection timeout
- Instance showing as "not managed"

---

# Root Cause Investigation

Multiple components were investigated.

## 1 IAM Role Missing

SSM requires the EC2 instance to have an IAM role attached.

Required role:

AmazonSSMManagedInstanceCore

Without this role the instance cannot register with Systems Manager.

Fix:

Attach IAM role to EC2 instance.

---

## 2 Instance Profile Not Attached

Even when the role exists, the EC2 instance must have an **instance profile** attached.

Fix:

Attach the role during instance launch or modify the instance to include the role.

---

## 3 SSM Agent Not Running

The SSM agent must be installed and running on the EC2 instance.

Check:


sudo systemctl status amazon-ssm-agent


Fix:


sudo systemctl start amazon-ssm-agent


---

## 4 No Internet Access

SSM requires outbound connectivity to AWS endpoints.

The instances were running in **private subnets**, which caused connectivity issues.

Two solutions were considered:

Option 1: NAT Gateway

Allow instances to access internet through NAT.

Option 2: VPC Endpoints

Create endpoints for:


ssm
ssmmessages
ec2messages


VPC endpoints allow private communication with Systems Manager.

---

## 5 Security Group Configuration

Security groups were verified to ensure outbound traffic was allowed.

Required:

Outbound HTTPS (443)

---

## 6 Route Table Configuration

Private subnet route tables were checked.

Instances must be able to reach:

AWS SSM endpoints.

---

# Final Resolution

The issue was resolved by ensuring the following configuration:

- EC2 IAM role attached
- AmazonSSMManagedInstanceCore policy added
- SSM agent running
- outbound HTTPS allowed
- correct route table configuration

Once these were fixed, the EC2 instances successfully registered with Systems Manager and sessions could be started.

---

# Key Learning

This troubleshooting process highlighted how **multiple AWS components interact**:

IAM + Networking + EC2 configuration + AWS managed services.

Understanding these dependencies is critical when designing production infrastructure.