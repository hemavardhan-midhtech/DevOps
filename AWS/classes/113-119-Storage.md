# S3, websites and EBS

[Previous](107-112-Regions-and-IAM.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](120-124-Networking.md)

**Learning goal** — Choose object or block storage and explain where each file lives.

Guide 113–119 · Udemy 116–122 · Lessons completed · [Course index](../../Course/README.md)

**Lessons completed** · [S3 revision](../S3.md) · [EBS](#class-119-elastic-block-store) · [Networking](120-124-Networking.md)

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

*7 min* · Udemy 116 · [Back to topics](#topics)

**Overview** — Amazon Simple Storage Service (S3) stores data as objects. Your Bash monitor creates a local report. If you upload a copy to S3, an authorized reader can fetch it by name even after the original server is gone.

**Read an S3 address** — `s3://example-health-lab/reports/2026/12/health.txt`

| Term | In this example | Why it matters |
| --- | --- | --- |
| Bucket | `example-health-lab` | Container created in a chosen Region. Its policies and settings apply to the data. |
| Object | The report bytes and associated metadata | Uploading a revised report to the same key changes the current object. |
| Key | `reports/2026/12/health.txt` | The complete, case-sensitive name inside the bucket. |
| Prefix | `reports/2026/12/` | A shared beginning used to list objects or scope a rule. |
| Metadata | `Content-Type: text/plain` | Tells a client how to interpret the bytes. |
| Tag | `purpose=lab` | A separate label that can help select objects for a lifecycle rule. |
| Version ID | Assigned by S3 with versioning enabled | Selects one particular revision of the key. |

**Folders and naming** — A general purpose bucket has a flat key space. The console uses slashes to display folders. Changing `health.txt` to `Health.txt` refers to a different key. In the shared global namespace, a general purpose bucket name must be unique within its AWS partition. AWS also supports an account regional namespace with separate naming rules.

**Example** — Save dated reports under distinct keys for a daily history. Use a stable key like `reports/today.txt` if a dashboard always needs the newest report. S3 provides strong read-after-write consistency for successful object writes. A browser or CDN may still return a cached copy.

**Practice** — Which part should change to store tomorrow’s report without replacing today’s?

<details>
<summary>Show answer</summary>

Keep the bucket and change the key, for example from `reports/2026/12/16.txt` to `reports/2026/12/17.txt`. Both share the same monthly prefix.

</details>

## Class 114 Availability, durability and replication

*6 min* · Udemy 117 · [Back to topics](#topics)

**Overview** — Ask three questions during an incident. Can we read the report now? Has the data survived? Can we recover the revision we need?

| Concept | What it addresses | Example |
| --- | --- | --- |
| Availability | Access when needed | A service outage temporarily interrupts reads. |
| Durability | Survival of stored data over time | S3 Standard stores redundant data across at least three Availability Zones. |
| Versioning | Earlier states of the same key | Recover the report before a bad upload. |
| Replication | A separate copy in another bucket | Keep reports in another Region or account. |
| Object Lock | Protection of object versions against removal or overwrite for a retention period or legal hold | Preserve audit evidence using a defined retention policy. |

**Numbers in context** — S3 Standard is designed for 99.999999999% durability and 99.99% availability over a year. These are different design targets. Storage classes vary, and neither number measures the uptime of your application.

### Versioning and delete markers

![With versioning enabled, overwriting v1 creates v2. Deleting the key hides both versions behind a delete marker. Removing that marker reveals v2.](../architecture-diagrams/s3-version-history.svg)

**Example** — With versioning enabled, deleting by key normally creates a delete marker. Removing that specific marker makes the previous version current again. To recover v1 instead, copy v1 back to the same key as a new current version. Deleting a particular version by its ID permanently removes that version if permitted. Retained versions consume storage.

### Replication choices

| Choice | Destination | Why choose it? |
| --- | --- | --- |
| Same-Region Replication (SRR) | Another bucket in the same Region | Consolidate logs or separate ownership. |
| Cross-Region Replication (CRR) | A bucket in another Region | Maintain a remote copy for regional recovery. |
| S3 Batch Replication | A configured replication destination | Backfill existing eligible objects or retry missed copies. |

Live replication is asynchronous. Enable versioning on both buckets, configure the replication role and select the objects to copy. Check replication status before relying on the destination. Existing objects need a backfill plan. Review delete-marker behavior and retention separately.

**Practice** — A user overwrites the correct report with an empty one. Will a second Region guarantee recovery?

<details>
<summary>Show answer</summary>

The empty report may replicate too. Look for a retained earlier version, confirm its contents and restore it. Test recovery before treating the second bucket as a backup.

</details>

## Class 115 Storage classes

*10 min* · Udemy 118 · [Back to topics](#topics)

**Overview** — Start with the longest acceptable wait for a read. Then compare frequency, resilience, object size, minimum billable duration and retrieval costs.

| Storage class | Useful for | Access | Minimum storage duration |
| --- | --- | --- | --- |
| Standard | Live website assets | Milliseconds | None |
| Intelligent-Tiering | Unpredictable usage | Immediate in online tiers, restore for optional archive tiers | None |
| Standard-IA | Rarely opened reports that must be ready now | Milliseconds, retrieval fee | 30 days |
| One Zone-IA | Re-creatable copies in one AZ | Milliseconds, retrieval fee | 30 days |
| Express One Zone | Latency-sensitive work in a directory bucket in one AZ | Single-digit milliseconds | None |
| Glacier Instant Retrieval | Rarely opened archives needed immediately | Milliseconds, retrieval fee | 90 days |
| Glacier Flexible Retrieval | Archives that can wait for restoration | Minutes to hours | 90 days |
| Glacier Deep Archive | Long-term records with a slow recovery window | Hours | 180 days |

**IA** means infrequent access. The minimum duration is a billing rule. Removing an object earlier can still incur charges for the remaining period. A single-zone class exposes the copy to loss of that zone.

### Lifecycle rules

**Example** — For large monthly log bundles, a possible rule keeps the first 30 days in Standard, transitions to Standard-IA on day 30 and Glacier Flexible Retrieval on day 120. Apply the rule only to a matching archive prefix. Decide separately when current and noncurrent versions may expire.

**Small-file trap** — A 4 KB health report is below the default 128 KB minimum for transitions in new lifecycle configurations. Intelligent-Tiering also leaves objects below 128 KB in its frequent tier. Compare request costs and recovery needs before bundling small reports.

**Practice** — A rarely read incident file must open within seconds. Would Deep Archive meet that requirement?

<details>
<summary>Show answer</summary>

No. Compare Standard-IA and Glacier Instant Retrieval for immediate reads. Include retrieval fees, object size and expected retention. Keep the only copy of important evidence in a resilient storage design.

</details>

## Class 116 Bucket demonstration

*7 min* · Udemy 119 · [Back to topics](#topics)

**Overview** — Create a private location, upload one harmless sample, then prove the intended reader can fetch the exact bytes. This walkthrough describes an optional lab using your approved AWS environment.

| Setting | Decision and reason |
| --- | --- |
| Bucket and Region | Choose a general purpose bucket in the intended Region. Use a separate bucket for site assets. |
| Object Ownership | Bucket owner enforced keeps ACLs disabled and centralizes access in policies. |
| Block Public Access | Keep all four settings enabled for the report bucket. Check organization and account restrictions too. |
| IAM and bucket policies | Give the writer PutObject and the reader GetObject on the intended prefix. Listing keys uses ListBucket on the bucket. |
| Encryption | New uploads receive server-side encryption by default. SSE-S3 uses S3-managed keys. SSE-KMS uses AWS KMS keys and requires appropriate key access. |
| Versioning | Enable before testing revisions. Plan how old versions will be retained and billed. |

**Lab walkthrough**

1. In the S3 console, inspect the settings above. Pick an isolated lab prefix and a sample text file containing no personal or production information.
2. Upload the sample under a new key. Check its full key, size, content type, storage class and encryption in Properties.
3. Download with an authorized reader. Compare the bytes against the original using the [CLI exercise](../S3.md#verify-a-private-upload).
4. If versioning is enabled, upload a changed sample to the same key. Show versions and identify the current and earlier revisions.
5. Record the result without exposing account identifiers or credentials. Remove only your disposable lab objects and versions when finished.

**Example** — An uploader can write a report and still receive AccessDenied on a read. Follow the [class 112 policy examples](107-112-Regions-and-IAM.md#bucket-and-object-permissions) before widening permissions.

**Practice** — A HEAD request returns 403. Does that prove the object exists?

<details>
<summary>Show answer</summary>

No. A missing object can return 403 when the caller lacks ListBucket. A caller with that permission normally gets 404 for a missing key. Confirm the exact key, caller, object permissions and applicable policies.

</details>

## Class 117 Static website concepts

*12 min* · Udemy 120 · [Back to topics](#topics)

**Overview** — S3 serves built files such as HTML, CSS, JavaScript and images. The browser executes client-side JavaScript. A server-side API still needs a separate runtime for tasks such as saving a review.

| Question | Direct S3 website endpoint | CloudFront with a private S3 REST origin |
| --- | --- | --- |
| Where does the browser connect? | Regional website endpoint using HTTP | CloudFront distribution using HTTPS |
| How are files read? | Public readers need access to the website objects | Origin access control (OAC) lets CloudFront sign requests to S3 |
| What serves the root URL? | Configured index document | CloudFront default root object, usually `index.html` |
| What about missing pages? | Optional S3 error document | Configure CloudFront error handling or route rewrites |
| Can OAC protect this origin? | No, a website endpoint is a custom origin | Yes, use a regular S3 bucket origin |

**Example** — A visitor opens your portfolio. DNS resolves the hostname. CloudFront can return a cached page or fetch it from the private bucket. The website can be publicly readable through CloudFront while direct anonymous S3 reads stay blocked.

[View the DNS lookup and cache hit or miss diagram](../architecture-diagrams/Diagrams.md#2-static-website-on-s3)

**Practice** — Why might the old homepage appear after an upload succeeds?

<details>
<summary>Show answer</summary>

Compare the current S3 object with the response served by CloudFront and the browser. Review cache headers and expiry. Use versioned filenames for assets and update the HTML that references them. Invalidate changed paths when necessary.

</details>

## Class 118 Static website lab

*9 min* · Udemy 121 · [Back to topics](#topics)

**Overview** — For [assignment 21](../Assignments.md), publish only the portfolio build. Keep health reports and configuration backups separate. This example uses HTTPS with a private S3 origin. Check pricing before creating a distribution.

1. **Inspect the build.** Confirm the output directory contains `index.html` and each asset referenced by the page. Exclude source secrets, local settings and logs.
2. **Map paths.** Upload the contents of the build directory to the site bucket. A page requesting `/assets/site.css` needs the key `assets/site.css` at the origin when no origin path is configured.
3. **Connect CloudFront.** Select the regular S3 bucket origin, use OAC with signed requests, and allow the CloudFront service to read site objects only for the intended distribution ARN. Keep S3 Block Public Access enabled.
4. **Configure delivery.** Set the default root object to `index.html`, redirect HTTP to HTTPS and wait for deployment. Test the distribution hostname before adding a custom domain.
5. **Collect evidence.** Record the homepage, one asset and a missing path. Compare each response with the table. Clean up unused lab resources after the exercise.

| Observation | Likely explanation | First check |
| --- | --- | --- |
| Root fails but `/index.html` opens | No default root object | Check the distribution setting. |
| HTML loads without styling | Missing CSS key or wrong content type | Compare the URL, capitalization and response type with the build. |
| Asset returns 200 with HTML | A fallback returned the app shell | Inspect the response body and narrow the rewrite rule. |
| All objects return 403 | Origin permissions or wrong origin type | Check the origin, OAC and distribution ARN in the bucket policy. |
| Nested route fails on refresh | Browser requests a key absent from S3 | Rewrite valid client-side routes while preserving real asset errors. |

**Example** — A homepage may return 200 while the JavaScript bundle fails. A useful SRE check verifies a visible page element and a required asset alongside the status code.

**Practice** — For a missing image, should the server return the homepage with status 200?

<details>
<summary>Show answer</summary>

No. Preserve an error response for missing assets. A private origin may produce 403 or 404 depending on access. Returning HTML would hide the broken link from a status-only check.

</details>

## Class 119 Elastic Block Store

*6 min* · Udemy 122 · [Back to topics](#topics)

**Overview** — An EBS volume provides block storage for EC2. A filesystem can live on it. A volume and its instance must share an Availability Zone. Snapshots support restoration to a new volume.

### How an EBS volume becomes usable

| Layer | What it means | Read-only Linux check |
| --- | --- | --- |
| Volume | A virtual disk attached to an EC2 instance in the same Availability Zone | `lsblk` shows the device and any partitions. |
| Filesystem | The structure Linux uses to organize data on the device | `lsblk -f` shows detected filesystem types and UUIDs. |
| Mount point | The directory where a filesystem becomes accessible | `findmnt -T /var/log` identifies the filesystem holding the logs. |
| Capacity | Space available to the application | `df -h /var/log` shows usage for that filesystem. |

### Which volume type fits?

| Type | Workload | Metric to watch |
| --- | --- | --- |
| General Purpose SSD (gp3) | Boot disks and everyday application storage | Latency and operations per second (IOPS) |
| Provisioned IOPS SSD (io2) | Databases needing sustained random reads and writes | IOPS and tail latency |
| Throughput Optimized HDD (st1) | Large sequential scans of frequently used data | MiB transferred per second |
| Cold HDD (sc1) | Infrequently accessed sequential data | Cost and acceptable read time |

**IOPS vs throughput** — At 1,000 operations per second, 4 KiB per operation transfers about 3.9 MiB/s. At 64 KiB per operation, the same operation count transfers 62.5 MiB/s. Match the disk to the workload and check the EC2 instance’s own limits.

**Recovery** — Stopping an EBS-backed instance retains its EBS volumes and storage charges. On termination, each volume’s DeleteOnTermination setting matters. A snapshot captures a point in time. Coordinate writes for application consistency, restore to a new volume in the desired zone and verify the files before relying on it.

**Example** — A volume can appear in `lsblk` before it appears in `df -h`. Check the mount point and filesystem before writing data or formatting an existing disk.

| Question | S3 | EBS |
| --- | --- | --- |
| How does the app access data? | Object API and key | Block device, typically via a filesystem |
| Where does it fit? | Cover images and reports | EC2 boot disk or working files |
| How can I recover data? | Earlier versions if versioning was enabled | Restore a snapshot to a new volume |

**Practice** — Compare `lsblk` with `df -h`. The first lists block devices and the second reports mounted filesystems. Review the volume’s termination behavior.

<details>
<summary>Why might the monitor still report a full root disk after adding a volume?</summary>

Attaching a volume leaves existing paths unchanged. If the monitor writes under `/var/log`, check which filesystem backs that path. An unused volume adds no space to the root filesystem. Inspect existing data before formatting or mounting anything.

</details>

## Check your understanding

Would you use EBS or S3 for a mounted disk on a VM?

<details>
<summary>Show answer</summary>

Use EBS for a block volume. S3 suits objects accessed by key, such as archived reports.

</details>

## AWS references

- [EBS volumes](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volumes.html) · [Volume types](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-volume-types.html) · [Snapshots](https://docs.aws.amazon.com/ebs/latest/userguide/ebs-snapshots.html)

- [S3 basics](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Welcome.html) · [Bucket names](https://docs.aws.amazon.com/AmazonS3/latest/userguide/bucketnamingrules.html)
- [Versioning](https://docs.aws.amazon.com/AmazonS3/latest/userguide/Versioning.html) · [Replication](https://docs.aws.amazon.com/AmazonS3/latest/userguide/replication.html)
- [Storage class comparison](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html) · [Lifecycle transitions](https://docs.aws.amazon.com/AmazonS3/latest/userguide/lifecycle-transition-general-considerations.html)
- [Block Public Access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html) · [Encryption](https://docs.aws.amazon.com/AmazonS3/latest/userguide/UsingEncryption.html)
- [CloudFront OAC](https://docs.aws.amazon.com/AmazonCloudFront/latest/DeveloperGuide/private-content-restricting-access-to-s3.html) · [HeadObject responses](https://docs.aws.amazon.com/AmazonS3/latest/API/API_HeadObject.html)

[S3 website hosting](https://docs.aws.amazon.com/AmazonS3/latest/userguide/WebsiteHosting.html) · [EC2 concepts](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/concepts.html)

[Previous](107-112-Regions-and-IAM.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](120-124-Networking.md)
