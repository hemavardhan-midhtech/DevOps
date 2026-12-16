# AWS architecture diagrams

## 1. Public and private subnets in a VPC

Web requests reach the application through the load balancer. The optional bastion host gives administrators a separate route to the EC2 instances.

![Web traffic reaches EC2 through the load balancer. Administrators use the optional bastion host. EC2 connects to private RDS.](vpc-subnets.svg)

## 2. Static website on S3

Route 53 handles the DNS lookup. The browser then requests the file from CloudFront, which only contacts S3 when it needs a copy.

```mermaid
sequenceDiagram
    participant B as Browser
    participant D as Route 53
    participant C as CloudFront
    participant S as Private S3 bucket
    B->>D: Resolve website name via DNS
    D-->>B: Return CloudFront addresses
    B->>C: Request index.html over HTTPS
    alt Cache hit
        C-->>B: Return cached page
    else Cache miss
        C->>S: Fetch index.html
        S-->>C: Return file
        C-->>B: Return page
    end
```

In this example, CloudFront uses origin access control (OAC) to read objects from the private S3 bucket.

## 3. CloudWatch monitoring and email alerts

Each service publishes metrics to CloudWatch. An alarm evaluates a selected metric and can notify an Amazon SNS topic when it enters the **ALARM** state.

```mermaid
flowchart TD
    EC2["EC2"] -->|CPU utilization| CW["CloudWatch metrics"]
    RDS["RDS"] -->|Database connections| CW
    Lambda["Lambda"] -->|Errors| CW
    CW --> Alarm{"CloudWatch alarm"}
    Alarm -->|Enters ALARM| SNS["Amazon SNS topic"]
    Alarm -->|Remains OK| Monitor["Continue monitoring"]
    SNS --> Email["Email to confirmed subscribers"]
```

**Example** — An alarm watches average EC2 CPU utilization. If it exceeds 80% for three consecutive five-minute periods, the alarm enters **ALARM** and SNS sends an email.
