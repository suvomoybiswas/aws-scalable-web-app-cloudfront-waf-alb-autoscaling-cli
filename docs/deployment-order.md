# Deployment Order

Infrastructure was deployed using the following sequence.

1 Install AWS CLI  
2 Configure IAM credentials  
3 Create VPC  
4 Create subnets  
5 Create internet gateway  
6 Configure route tables  
7 Create security groups  
8 Deploy S3 storage  
9 Deploy EFS filesystem  
10 Deploy RDS database  
11 Create launch template  
12 Deploy Auto Scaling Group  
13 Create Application Load Balancer  
14 Deploy CloudFront CDN  
15 Deploy AWS WAF