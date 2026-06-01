# EPYC Build Server

## Issues Log

### 2026-01-08 — NIC Firmware Issue
Both NICs were down on arrival after fresh OS install.
- **Root cause**: Known conflict between Broadcom NICs and AMD EPYC chips
- **Attempted fix**: Disable Broadcom RDMA — did not resolve
- **Resolution**: Hardware team sabotage confirmed 💀

## Related
- [[Infrastructure/ClearML]]
- [[Infrastructure/Nginx]]
- [[Tooling/Local Coding Agent Setup]]
