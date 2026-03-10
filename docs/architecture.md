# Architecture Design

The architecture follows a layered cloud design.

Layers:

1. CDN Layer
CloudFront provides global caching.

2. Security Layer
AWS WAF protects against common web attacks.

3. Load Balancing Layer
Application Load Balancer distributes traffic.

4. Compute Layer
EC2 instances run application servers inside Auto Scaling Group.

5. Storage Layer
EFS provides shared storage for application instances.

6. Database Layer
Amazon RDS MySQL stores application data.