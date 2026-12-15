# RDS troubleshooting notes

Amazon RDS manages database infrastructure. The application still needs a reachable endpoint, the correct port and valid database permissions.

| Symptom | First check | Next question |
| --- | --- | --- |
| Connection timeout | Endpoint DNS, routes and security groups | Can the application reach the database port? |
| Authentication error | Database user and configured secret version | Did a rotation leave a client using an old value? |
| Slow queries | CPU, active connections and read/write latency | Does the spike align with a deploy or query change? |

A Multi-AZ DB instance deployment provides a standby for failover. A read replica can serve read traffic. Neither replaces recovery from an accidental data change. Practice a restore to a separate test instance and verify the expected records.
