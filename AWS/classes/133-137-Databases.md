# RDS and EpicBooks

[Previous](125-132-Compute.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](138-145-Scaling.md)

**Lessons 133–137** · Distinguish application, connection and data problems.

## 133 · Data types and storage

*5min* · Structured records fit defined fields, semi-structured documents can vary by item and unstructured files hold content such as images. Access patterns and consistency requirements guide the storage choice.

**Practice** — For a book review app, separate cover images, review records and diagnostic logs. Explain the queries required for each.

## 134 · Relational databases

*5min* · Tables represent entities. Primary keys identify rows, foreign keys connect related data and transactions group changes that must succeed together. Indexes can speed reads while adding write overhead.

**Practice** — Sketch a books table and a reviews table linked by book ID. Decide how to avoid storing a review for a nonexistent book.

## 135 · Managed databases with RDS

*7min* · RDS manages infrastructure tasks for database engines. The application team still owns schema design, access, queries and recovery requirements. Backups and a standby solve different failures.

**Practice** — Explain why an accidental data change may require a restore even when the standby is healthy.

## 136 · RDS setup

*12min* · Choose the engine, size, storage, subnet group, connectivity and backup settings. Use a private database endpoint and a restricted application access path. Check cost before selecting a deployment option.

**Practice** — Confirm the endpoint, port and database name from the application environment. Keep database credentials outside source control and screenshots.

## 137 · EpicBooks monolith deployment

*25min* · A monolith can run as one application and use a separate MySQL database. Configuration must connect the process to the correct endpoint, credentials and initialized schema.

**Practice** — Check the service locally, then load a record, save a test change and read it again. Separate network timeouts, authentication errors and missing tables in your notes.

## AWS references

[RDS Multi-AZ deployments](https://docs.aws.amazon.com/AmazonRDS/latest/UserGuide/Concepts.MultiAZ.html)

[Previous](125-132-Compute.md) · [AWS index](../README.md) · [Assignments](../Assignments.md) · [Next](138-145-Scaling.md)
