# S3, websites and EBS

[Previous](107-112-Regions-and-IAM.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](120-124-Networking.md)

**Learning goal** — Choose object or block storage and explain where each file lives.

Classes 113–119 · AWS in progress · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [113 · S3 object storage](#class-113-s3-object-storage) | 7 min | Locate an object by bucket and exact key. |
| [114 · Availability, durability and replication](#class-114-availability-durability-and-replication) | 6 min | Explain data survival, current access and copies in another location. |
| [115 · Storage classes](#class-115-storage-classes) | 10 min | Choose storage by retrieval needs and total cost. |
| [116 · Bucket demonstration](#class-116-bucket-demonstration) | 7 min | Verify an upload and its access settings. |
| [117 · Static website concepts](#class-117-static-website-concepts) | 12 min | Explain how static files reach a browser over HTTPS. |
| [118 · Static website lab](#class-118-static-website-lab) | 9 min | Diagnose broken assets and nested page refreshes. |
| [119 · Elastic Block Store](#class-119-elastic-block-store) | 6 min | Connect a virtual disk to the filesystem Linux uses. |

## Class 113 S3 object storage

*7 min* · [Back to topics](#topics)

**Overview** — Amazon S3 stores objects in buckets. A key identifies an object, and prefixes organize related keys. A web server can retrieve a file by key without mounting a disk.

**Example** — For `s3://demo-books/covers/42.jpg`, the bucket is `demo-books` and the full key is `covers/42.jpg`. Changing capitalization requests a different object.

**Practice** — Give a sample report a key such as `reports/2026/12/health.txt`. Identify which part is the prefix.

## Class 114 Availability, durability and replication

*6 min* · [Back to topics](#topics)

**Overview** — Availability concerns whether an object can be accessed now. Durability concerns whether data survives over time. Many classes use multiple zones. Configured replication can copy objects to a separate bucket for a different recovery or access goal.

**Example** — A temporary outage may leave every object intact. Versioning helps recover an older revision after an overwrite. Replication maintains another copy under configured rules.

**Practice** — Explain why a permission error does not prove data loss. Compare versioning for accidental overwrites with replication for a second location.

## Class 115 Storage classes

*10 min* · [Back to topics](#topics)

**Overview** — Choose a class using access frequency, retrieval time, resilience needs and minimum storage costs. Standard suits active data. Some archive classes require a restore before data can be read.

**Example** — Visitors expect cover images immediately. Archived reports may tolerate a restore delay. Check retrieval charges and minimum storage periods before moving short-lived files.

| Example | Candidate class | Decision to check |
| --- | --- | --- |
| Website images | S3 Standard | Frequent immediate reads |
| Rarely opened reports | S3 Standard-IA | Immediate access with retrieval fees |
| Long-term archives | S3 Glacier Deep Archive | Can readers wait for a restore? |

**Practice** — Compare a live homepage with year-old incident reports. Decide how quickly each must be available and how often it will be retrieved.

## Class 116 Bucket demonstration

*7 min* · [Back to topics](#topics)

**Overview** — A bucket has a Region, access configuration and optional versioning. Uploading an object does not automatically give anonymous visitors permission to read it.

**Example** — A successful upload only confirms the write. Read the sample back with the intended identity, then compare its size and content type with the source.

**Practice** — Use a nonsensitive sample file. Verify its key, content type and intended access. If versioning is enabled, account for older versions during cleanup.

## Class 117 Static website concepts

*12 min* · [Back to topics](#topics)

**Overview** — Static hosting serves files such as HTML, CSS and JavaScript. Server-side business logic requires a separate execution environment. S3 website endpoints use HTTP. For HTTPS, consider managed hosting or CloudFront with a private S3 origin.

**Example** — With CloudFront and a private S3 REST origin, CloudFront handles browser HTTPS and fetches objects on a cache miss. An S3 website endpoint uses a different access model.

[Trace the DNS lookup, CloudFront cache hit and S3 fetch](../architecture-diagrams/Diagrams.md#2-static-website-on-s3).

**Practice** — Draw the path from the browser to the index page. Identify where TLS terminates and which component serves missing paths.

## Class 118 Static website lab

*9 min* · [Back to topics](#topics)

**Overview** — Publish the built site files with the correct paths and content types. Distinguish a missing object from an access failure. Keep private reports and credentials outside the public build.

**Example** — If the home page loads without styling, inspect the CSS request URL and response type. A route fallback that returns HTML for missing CSS can still produce HTTP 200.

**Practice** — Check the home page, a CSS file and a nonexistent page. Test a direct refresh on a nested route. Avoid changing account-wide public access settings for a demo.

## Class 119 Elastic Block Store

*6 min* · [Back to topics](#topics)

**Overview** — An EBS volume provides block storage for EC2. A filesystem can live on it. A volume and its instance must share an Availability Zone. Snapshots support restoration to a new volume.

**Example** — A volume can appear in `lsblk` before it appears in `df -h`. Check the mount point and filesystem before writing data or formatting an existing disk.

| Question | S3 | EBS |
| --- | --- | --- |
| How does the app access data? | Object API and key | Block device, typically via a filesystem |
| Where does it fit? | Cover images and reports | EC2 boot disk or working files |
| How can I recover data? | Earlier versions if versioning was enabled | Restore a snapshot to a new volume |

**Practice** — Compare `lsblk` with `df -h`. The first lists block devices and the second reports mounted filesystems. Review the volume’s termination behavior.

## Check your understanding

Would you use EBS or S3 for a mounted disk on a VM?

<details>
<summary>Show answer</summary>

Use EBS for a block volume. S3 suits objects accessed by key, such as archived reports.

</details>

## AWS references

[S3 website hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html) · [S3 storage classes](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html) · [EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[Previous](107-112-Regions-and-IAM.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](120-124-Networking.md)
