# Networking and tools · Section 2

**Completed** · [Classes 10–21](Classes.md) · [Illustrated guide (PDF)](docs/Networking-and-Tools.pdf) · [Course index](../Course/README.md)

## Trace one request

```mermaid
flowchart TD
    B[Browser] --> D{DNS resolves?}
    D -->|No| N[Check hostname and resolver]
    D -->|Yes| C{Connection succeeds?}
    C -->|No| P[Check route and listening port]
    C -->|Yes| H{Expected HTTP result?}
    H -->|No| R[Inspect routing and application logs]
    H -->|Yes| V[Verify the user action]
```

Try `getent hosts example.com` and `curl -I https://example.com` in Ubuntu. The first command checks address resolution. The second requests response headers. A successful response still leaves the actual task, such as saving a review, to test.

[Previous · Setup](../Start-Here/README.md) · [Next · Linux](../Linux/README.md)
