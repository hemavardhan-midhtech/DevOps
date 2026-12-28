# Two-tier and three-tier applications

[Previous](138-145-Scaling.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md)

**Learning goal** — Trace a review from the browser to durable storage and identify failure points.

Guide 146–152 · Udemy 149–155 · Lessons completed · [Course index](../../Course/README.md)

The three high-availability lessons are numbered parts in Udemy. The focus for each part below is a suggested way to study the design. Confirm the exact order of steps in the videos.

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [146 · Two-tier deployment](#class-146-two-tier-deployment) | 1 h 10 min | Connect the application tier to a private database and test a write. |
| [147 · Debug the two-tier deployment](#class-147-debug-the-two-tier-deployment) | 16 min | Use the first failed operation to narrow down a deployment issue. |
| [148 · Two-tier high availability · Part 1](#class-148-high-availability-i-identify-failure-points) | 30 min | Study focus for part 1 — find shared failure points. |
| [149 · Two-tier high availability · Part 2](#class-149-high-availability-ii-replace-application-instances) | 38 min | Study focus for part 2 — make replacement servers reproducible. |
| [150 · Two-tier high availability · Part 3](#class-150-high-availability-iii-database-recovery) | 20 min | Study focus for part 3 — recover database connections after failover. |
| [151 · Book Review architecture](#class-151-book-review-architecture) | 11 min | Trace a Book Review request through the three logical tiers. |
| [152 · Deploy the Book Review application](#class-152-deploy-the-book-review-application) | 1 h 24 min | Verify that one submission creates exactly one durable review. |

## Class 146 Two-tier deployment

*1 h 10 min* · Udemy 149 · [Back to topics](#topics)

**Overview** — The application tier handles requests and the database tier persists data. Build the network and access path, configure the database, connect the application, then validate a complete transaction.

**Example** — Start with a known book. Save one change, fetch the same ID through a new request and compare the returned value. This tests more than opening the home page.

**Deployment check** — Treat the app and database as separate failure boundaries. Verify the local app response, then database login, schema and one durable write in that order.

**Practice** — Draw the request path. Verify the local app response, database connection, record creation and retrieval separately. Record which step first fails.

## Class 147 Debug the two-tier deployment

*16 min* · Udemy 150 · [Back to topics](#topics)

**Overview** — Narrow the fault by testing one boundary at a time. Name resolution, TCP connectivity, database login and query execution can fail independently.

**Example** — A database login error means a server replied. Confirm the endpoint and account before investigating table migrations. A missing table points to a later step.

| First symptom | Check first | Evidence to collect |
| --- | --- | --- |
| Hostname cannot resolve | Endpoint spelling and DNS | Lookup result from the app environment |
| Connection times out | Port, network path and database state | Destination and elapsed time |
| Login rejected | Application identity and configured secret | Error code without credentials |
| Table missing | Selected database and migrations | Expected schema version |
| Saved item disappears | Commit result and read path | Same record ID in both requests |

**Deployment check** — Use one request ID across the browser and app logs. A database timeout and a rejected login point to different checks even when both appear as HTTP 500.

**Practice** — A timeout suggests inspecting the network path or service availability. An authentication error points to the identity or database grants. A missing table points to schema initialization.

## Class 148 High availability I Identify failure points

*30 min* · Udemy 151 · [Back to topics](#topics)

**Overview** — Study the design for single points of failure. Two processes on one VM share a host. Two VMs in one zone still share that zone. Spread capacity across zones and keep enough capacity to tolerate loss.

**Example** — Two instances in one zone can both disappear during the same outage. Sketch the remaining request path when each zone is unavailable in turn.

**Deployment check** — Remove one zone from your diagram. Check which entry point, compute capacity and database endpoint remain reachable.

**Practice** — Mark which components share a zone. If one zone disappears, trace whether users can still reach a healthy application instance.

## Class 149 High availability II Replace application instances

*38 min* · Udemy 152 · [Back to topics](#topics)

**Overview** — Use a repeatable launch template, an Auto Scaling group and a load balancer together. A replacement should start with the correct application version and become healthy without manual edits.

**Example** — If a server works only after someone edits its files manually, its replacement may fail. Move repeatable setup into the image or launch process and verify readiness.

**Deployment check** — Follow a replacement from launch to healthy registration. Verify that it serves the intended version without any manual edits to that instance.

**Practice** — Explain where persistent sessions and uploads live. Data held only on an individual VM may disappear when the group replaces it.

## Class 150 High availability III Database recovery

*20 min* · Udemy 153 · [Back to topics](#topics)

**Overview** — A traditional Multi-AZ DB instance deployment maintains a standby for failover. Multi-AZ DB clusters have a different reader model. Applications need to reconnect after a disruption. Backups remain necessary.

**Example** — A client may hold a broken connection after a primary changes. Reconnect using the database endpoint and check the previous transaction result before retrying a write.

**Deployment check** — After failover, establish a fresh connection and confirm a known record. Check whether the original write committed before retrying it.

**Practice** — Write a recovery checklist covering a fresh connection, a known read and a safe test write. Treat the result as unverified until a controlled lab test is performed.

## Class 151 Book Review architecture

*11 min* · Udemy 154 · [Back to topics](#topics)

**Overview** — Separate presentation, application logic and data storage. The browser displays a review, an API validates it and a database stores it. A logical tier need not correspond to exactly one machine.

**Example** — The browser collects a rating, the API validates its range and the database stores it against a book ID. Each layer has a distinct test.

```mermaid
sequenceDiagram
    participant UI as Browser
    participant API as Review API
    participant DB as Database
    UI->>API: Submit book ID and rating
    alt Invalid rating
        API-->>UI: Return validation error
    else Valid rating
        API->>DB: Save review and commit
        DB-->>API: Return saved review ID
        API-->>UI: Confirm creation
        UI->>API: Reload reviews
        API->>DB: Find reviews for this book
        DB-->>API: Return saved rows
        API-->>UI: Display the new review
    end
```

**Deployment check** — A public page can load when the API is broken. Track page load and successful submission as separate signals, and give only the API access to the database.

**Practice** — Draw the request that submits a review. Label the frontend URL, API route and database operation. Keep database credentials out of browser code.

## Class 152 Deploy the Book Review application

*1 h 24 min* · Udemy 155 · [Back to topics](#topics)

**Overview** — Validate each tier before testing the entire journey. Check frontend assets, API address and environment settings, then verify the backend can persist and return a review. Monitor user-visible success after deployment.

**Example** — Use a unique test marker. Save the review, reload through a fresh request and check that the marker occurs once. A second copy suggests a repeated submission or retry.

| Lab check | Pass condition |
| --- | --- |
| Open the site | HTML, CSS and JavaScript load |
| Submit a valid review | The API returns a saved ID |
| Submit an invalid rating | A validation error appears and no row is created |
| Refresh the page | The original ID appears exactly once |
| Finish the lab | Review retained data and remove unwanted billable resources |

**Deployment check** — Use a unique test review, capture its saved ID and retrieve it again after reload. A success banner alone cannot prove persistence.

**Practice** — Submit a sample review, reload the page and confirm exactly one saved record. If it fails, compare the browser request, API logs and database result. Finish by reviewing remaining billable resources.

## Check your understanding

How would you verify that a review survives an app replacement?

<details>
<summary>Show answer</summary>

In a disposable lab, save a synthetic review, replace the app instance under controlled conditions and retrieve the same record. Verify its ID and check for duplicates.

</details>

## AWS references

[RDS Multi-AZ deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.MultiAZ.html) · [Target health](https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html)

[Previous](138-145-Scaling.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md)
