# RDS and EpicBooks

[Previous](125-132-Compute.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](138-145-Scaling.md)

**Learning goal** — Distinguish application, connection and data problems.

Guide 133–137 · Udemy 136–140 · Lessons completed · [Course index](../../Course/README.md)

## Topics

| Class and topic | Time | What you’ll learn |
| --- | --- | --- |
| [133 · Data types and storage](#class-133-data-types-and-storage) | 5 min | Choose storage based on the shape and use of each record. |
| [134 · Relational databases](#class-134-relational-databases) | 5 min | Use keys and constraints to connect books to reviews. |
| [135 · Managed databases with RDS](#class-135-managed-databases-with-rds) | 7 min | Separate RDS operations from application responsibilities. |
| [136 · RDS setup](#class-136-rds-setup) | 12 min | Configure a database the application can reach privately. |
| [137 · EpicBooks monolith deployment](#class-137-epicbooks-monolith-deployment) | 25 min | Prove EpicBooks can read and persist a change. |

## Class 133 Data types and storage

*5 min* · Udemy 136 · [Back to topics](#topics)

**Overview** — Structured records fit defined fields, semi-structured documents can vary by item and unstructured files hold content such as images. Access patterns and consistency requirements guide the storage choice.

**Example** — A cover image is retrieved by key. Review rows need filtering by book and sorting by time. JSON event logs may have optional fields that vary between events.

**Deployment check** — A book row has a predictable schema, a JSON log may contain optional fields and a cover image is binary. Connect them with stable identifiers so you can investigate a single request.

**Practice** — For a book review app, separate cover images, review records and diagnostic logs. Explain the queries required for each.

## Class 134 Relational databases

*5 min* · Udemy 137 · [Back to topics](#topics)

**Overview** — Tables represent entities. Primary keys identify rows, foreign keys connect related data and transactions group changes that must succeed together. Indexes can speed reads while adding write overhead.

**Example** — A review for book 42 should reference an existing book row. A foreign key enforces that relationship even if the application misses a validation check.

```mermaid
erDiagram
    BOOK ||--o{ REVIEW : receives
    READER ||--o{ REVIEW : writes
    BOOK {
        int book_id PK
        string title
    }
    REVIEW {
        int review_id PK
        int book_id FK
        int reader_id FK
        int rating
    }
    READER {
        int reader_id PK
        string display_name
    }
```

One book can have zero or many reviews. Each review links to one book and one reader. **PK** identifies a row. **FK** refers to a row in another table.

**Deployment check** — An index on book_id can speed up fetching reviews for one book. Compare query plans and insertion cost before adding more indexes.

**Practice** — Sketch a books table and a reviews table linked by book ID. Decide how to avoid storing a review for a nonexistent book.

## Class 135 Managed databases with RDS

*7 min* · Udemy 138 · [Back to topics](#topics)

**Overview** — RDS manages infrastructure tasks for database engines. The application team still owns schema design, access, queries and recovery requirements. Backups and a standby solve different failures.

**Example** — RDS can handle infrastructure maintenance while a missing index still makes a query slow. Inspect the query plan and access pattern before resizing the database.

| Failure | Recovery option | Verify |
| --- | --- | --- |
| Primary instance unavailable | Multi-AZ failover when configured | App reconnects and reads a known row |
| Valid but unwanted deletion | Restore to a point before deletion if available | Check recovered rows and reconcile later changes |
| Slow query | Inspect query plan and indexes | Compare latency for the same input |

**Deployment check** — Separate availability from recovery. A standby can take over after an infrastructure failure. Restoring an earlier backup may be needed after a bad data update.

**Practice** — Explain why an accidental data change may require a restore even when the standby is healthy.

## Class 136 RDS setup

*12 min* · Udemy 139 · [Back to topics](#topics)

**Overview** — Choose the engine, size, storage, subnet group, connectivity and backup settings. Use a private database endpoint and a restricted application access path. Check cost before selecting a deployment option.

**Example** — For a MySQL lab, compare the endpoint, configured port, database name and application network access. A running database can still reject the application login.

**Deployment check** — Choose a DB subnet group, keep the endpoint private and allow the database port from the application security group. Confirm the database name and retrieve credentials through an approved secret source.

**Practice** — Confirm the endpoint, port and database name from the application environment. Keep database credentials outside source control and screenshots.

## Class 137 EpicBooks monolith deployment

*25 min* · Udemy 140 · [Back to topics](#topics)

**Overview** — A monolith can run as one application and use a separate MySQL database. Configuration must connect the process to the correct endpoint, credentials and initialized schema.

**Example** — Change a test book’s title and retrieve it in a new request. If the old value returns, check the write result, active database and any cached response.

**Deployment check** — Check the EpicBooks process locally, verify the configured database endpoint and confirm migrations ran. Read a known book, save one test edit and reload through a fresh request.

**Practice** — Check the service locally, then load a record, save a test change and read it again. Separate network timeouts, authentication errors and missing tables in your notes.

## Check your understanding

The app reaches the database but receives an authentication error. What does this suggest?

<details>
<summary>Show answer</summary>

The endpoint replied. Review the username, secret version and database permissions before redesigning the network.

</details>

## AWS references

[RDS Multi-AZ deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.MultiAZ.html)

[Previous](125-132-Compute.md) · [All 64 classes](README.md) · [AWS home](../README.md) · [Assignments](../Assignments.md) · [Next](138-145-Scaling.md)
