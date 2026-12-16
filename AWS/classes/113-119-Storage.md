# S3, websites and EBS

[Previous](107-112-Regions-and-IAM.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](120-124-Networking.md)

**Learning goal** — Choose object or block storage and explain where each file lives.

Classes 113–119 · AWS in progress · [Course index](../../Course/README.md)

## Class 113 S3 object storage

*7 min* · **Amazon S3 stores objects in buckets.**

A key identifies an object, and prefixes organize related keys. A web server can retrieve a file by key without mounting a disk.

**Practice** — Give a sample report a key such as `reports/2026/12/health.txt`. Identify which part is the prefix.

## Class 114 Availability, durability and replication

*6 min* · **Availability concerns whether an object can be accessed now.**

Durability concerns whether data survives over time. Many classes use multiple zones. Configured replication can copy objects to a separate bucket for a different recovery or access goal.

**Practice** — Explain why a permission error does not prove data loss. Compare versioning for accidental overwrites with replication for a second location.

## Class 115 Storage classes

*10 min* · **Choose a class using access frequency, retrieval time, resilience needs and minimum storage costs.**

Standard suits active data. Some archive classes require a restore before data can be read.

**Practice** — Compare a live homepage with year-old incident reports. Decide how quickly each must be available and how often it will be retrieved.

## Class 116 Bucket demonstration

*7 min* · **A bucket has a Region, access configuration and optional versioning.**

Uploading an object does not automatically give anonymous visitors permission to read it.

**Practice** — Use a nonsensitive sample file. Verify its key, content type and intended access. If versioning is enabled, account for older versions during cleanup.

## Class 117 Static website concepts

*12 min* · **Static hosting serves files such as HTML, CSS and JavaScript.**

Server-side business logic requires a separate execution environment. S3 website endpoints use HTTP. For HTTPS, consider managed hosting or CloudFront with a private S3 origin.

**Practice** — Draw the path from the browser to the index page. Identify where TLS terminates and which component serves missing paths.

## Class 118 Static website lab

*9 min* · **Publish the built site files with the correct paths and content types.**

Distinguish a missing object from an access failure. Keep private reports and credentials outside the public build.

**Practice** — Check the home page, a CSS file and a nonexistent page. Test a direct refresh on a nested route. Avoid changing account-wide public access settings for a demo.

## Class 119 Elastic Block Store

*6 min* · **An EBS volume provides block storage for EC2.**

A filesystem can live on it. A volume and its instance must share an Availability Zone. Snapshots support restoration to a new volume.

**Practice** — Compare `lsblk` with `df -h`. The first lists block devices and the second reports mounted filesystems. Review the volume’s termination behavior.

## Check your understanding

Would you use EBS or S3 for a mounted disk on a VM?

<details>
<summary>Show answer</summary>

Use EBS for a block volume. S3 suits objects accessed by key, such as archived reports.

</details>

## AWS references

[S3 website hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html) · [S3 storage classes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html) · [EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[Previous](107-112-Regions-and-IAM.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](120-124-Networking.md)
