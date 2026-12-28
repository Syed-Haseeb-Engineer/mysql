# CampusX DSMP SQL — Local Setup & Practice

Native Ubuntu 26.04 LTS workflow using PostgreSQL, MySQL (`campusx` / `campusx_user`), and DBeaver.

## Progress Log
- Verified PostgreSQL and MySQL services; configured TCP/password auth.
- Resolved Bash `!` history expansion and `auth_socket` vs. `caching_sha2_password` issues.
- Configured DBeaver (`allowPublicKeyRetrieval=TRUE` for local MySQL) and standardized DB name to `campusx`.
- Prepared schema/import handling for `smartphones_cleaned_v6.csv` (980 rows, 26 cols).

## PDF Anchors
- `Campusx_DSMP_Part2_Notes.pdf`: p. 18 (SQL command types), pp. 21–22 (980-phone aggregation sketches), p. 23 (`CREATE DATABASE campusx`), p. 24 (`users` table).
