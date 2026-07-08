# Access Log JSON Report

Parse the Apache-style access log located at `/app/access.log` and create a JSON summary report at `/app/report.json`.

## Required output

Create exactly one output file:

```text
/app/report.json

{
  "total_requests": 0,
  "unique_ips": 0,
  "status_counts": {},
  "top_path": ""
}

Field definitions

total_requests must be the total number of non-empty request lines parsed from /app/access.log.
unique_ips must be the number of distinct client IP addresses in /app/access.log.
status_counts must be an object whose keys are HTTP status codes as strings and whose values are the number of times each status code appears in /app/access.log.
top_path must be the most frequently requested path in /app/access.log. If multiple paths have the same highest count, choose the lexicographically smallest path.

Success criteria

Create /app/report.json.
/app/report.json must be valid JSON and must contain exactly these top-level keys: total_requests, unique_ips, status_counts, and top_path.
total_requests must equal the number of parsed non-empty request lines in /app/access.log.
unique_ips must equal the number of distinct client IP addresses in /app/access.log.
status_counts must exactly match the HTTP status-code counts from /app/access.log.
top_path must equal the most frequently requested path from /app/access.log, using lexicographic order as the tie-breaker.