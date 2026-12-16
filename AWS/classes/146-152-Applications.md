# Two-tier and three-tier applications

[Previous](138-145-Scaling.md) · [AWS index](../README.md) · [Assignments](../Assignments.md)

**Lessons 146–152** · Trace a review from the browser to durable storage and identify failure points.

The three high-availability lessons are numbered parts in Udemy. The focus for each part below is a suggested way to study the design. Confirm the exact order of steps in the videos.

## 146 · Two-tier deployment

*1hr 10min* · The application tier handles requests and the database tier persists data. Build the network and access path, configure the database, connect the application, then validate a complete transaction.

**Practice** — Draw the request path. Verify the local app response, database connection, record creation and retrieval separately. Record which step first fails.

## 147 · Debug the two-tier deployment

*16min* · Narrow the fault by testing one boundary at a time. Name resolution, TCP connectivity, database login and query execution can fail independently.

**Practice** — A timeout suggests inspecting the network path or service availability. An authentication error points to the identity or database grants. A missing table points to schema initialization.

## 148 · High availability I · Identify failure points

*30min* · Study the design for single points of failure. Two processes on one VM share a host. Two VMs in one zone still share that zone. Spread capacity across zones and keep enough capacity to tolerate loss.

**Practice** — Mark which components share a zone. If one zone disappears, trace whether users can still reach a healthy application instance.

## 149 · High availability II · Replace application instances

*38min* · Use a repeatable launch template, an Auto Scaling group and a load balancer together. A replacement should start with the correct application version and become healthy without manual edits.

**Practice** — Explain where persistent sessions and uploads live. Data held only on an individual VM may disappear when the group replaces it.

## 150 · High availability III · Database recovery

*20min* · A traditional Multi-AZ DB instance deployment maintains a standby for failover. Multi-AZ DB clusters have a different reader model. Applications need to reconnect after a disruption. Backups remain necessary.

**Practice** — Write a recovery checklist covering a fresh connection, a known read and a safe test write. Treat the result as unverified until a controlled lab test is performed.

## 151 · Book Review architecture

*11min* · Separate presentation, application logic and data storage. The browser displays a review, an API validates it and a database stores it. A logical tier need not correspond to exactly one machine.

**Practice** — Draw the request that submits a review. Label the frontend URL, API route and database operation. Keep database credentials out of browser code.

## 152 · Deploy the Book Review application

*1hr 24min* · Validate each tier before testing the entire journey. Check frontend assets, API address and environment settings, then verify the backend can persist and return a review. Monitor user-visible success after deployment.

**Practice** — Submit a sample review, reload the page and confirm exactly one saved record. If it fails, compare the browser request, API logs and database result. Finish by reviewing remaining billable resources.

## AWS references

[RDS Multi-AZ deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.MultiAZ.html) · [Target health](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html)

[Previous](138-145-Scaling.md) · [AWS index](../README.md) · [Assignments](../Assignments.md)
