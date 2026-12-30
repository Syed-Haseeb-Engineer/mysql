import csv
import re
import sys
from pathlib import Path
import numpy as np
import pandas as pd

if len(sys.argv) < 2:
    print("Usage: python scripts/preflight_csv_for_dbeaver.py <path/to/file.csv> [table_name]")
    sys.exit(1)

csv_path = Path(sys.argv[1])
table_name = sys.argv[2] if len(sys.argv) > 2 else re.sub(r"[^a-z0-9_]+", "_", csv_path.stem.lower()).strip("_") or "imported_table"

# 1. Raw CSV structural & encoding check
encoding_used = "utf-8"
try:
    raw_text = csv_path.read_text(encoding="utf-8")
except UnicodeDecodeError:
    encoding_used = "cp1252 (fallback)"
    raw_text = csv_path.read_text(encoding="cp1252", errors="replace")

rows = list(csv.reader(raw_text.splitlines()))
if not rows:
    print("ERROR: CSV is empty.")
    sys.exit(1)

header = rows[0]
expected_cols = len(header)
bad_rows = [(idx, len(r)) for idx, r in enumerate(rows[1:], start=2) if len(r) != expected_cols]
newline_cells = sum(1 for r in rows[1:] for cell in r if "\n" in cell or "\r" in cell)

print(f"File: {csv_path} | Encoding: {encoding_used} | Rows (excl. header): {len(rows)-1} | Cols: {expected_cols}")
print(f"Column-count mismatches: {len(bad_rows)}" + (f" (first 5: {bad_rows[:5]})" if bad_rows else ""))
print(f"Cells with embedded newlines: {newline_cells}")

# 2. Header hygiene check
clean_cols = []
seen = {}
for i, col in enumerate(header):
    base = re.sub(r"[^a-z0-9_]+", "_", col.strip().lower()).strip("_") or f"col_{i}"
    if base[0].isdigit():
        base = f"c_{base}"
    seen[base] = seen.get(base, 0) + 1
    final = base if seen[base] == 1 else f"{base}_{seen[base]}"
    clean_cols.append(final)
    if col != final or col.startswith("Unnamed:"):
        print(f"  [WARN] Header {i}: {col!r} -> suggested SQL identifier `{final}`")

# 3. Profile values as strings (no silent coercion)
df = pd.read_csv(csv_path, dtype=str, keep_default_na=False, encoding="utf-8" if encoding_used == "utf-8" else "cp1252")
df.columns = clean_cols

null_tokens = {"", "na", "n/a", "null", "none", "nan"}
ddl_lines = []

print(f"\n{'COLUMN':<26} {'BLANKS':>7} {'MAX_CH':>7} {'MAX_B':>7} {'MYSQL_TYPE'}")
print("-" * 86)

for col in df.columns:
    s = df[col]
    blanks = int(s.apply(lambda v: v.strip().lower() in null_tokens).sum())
    non_null = s[~s.apply(lambda v: v.strip().lower() in null_tokens)]
    null_sql = "NULL" if blanks > 0 else "NOT NULL"

    if len(non_null) == 0:
        mysql_type = "TEXT NULL"
        print(f"{col:<26} {blanks:>7} {0:>7} {0:>7} {mysql_type}")
        ddl_lines.append(f"    `{col}` {mysql_type}")
        continue

    max_ch = int(non_null.str.len().max())
    max_b = int(non_null.apply(lambda v: len(v.encode("utf-8"))).max())

    # Integer check
    if non_null.str.fullmatch(r"[+-]?\d+").all():
        vals = non_null.astype("int64")
        lo, hi = int(vals.min()), int(vals.max())
        mysql_type = f"INT {null_sql}" if (-2147483648 <= lo and hi <= 2147483647) else f"BIGINT {null_sql}"
    # Boolean check
    elif set(non_null.str.strip().str.lower().unique()) <= {"true", "false", "0", "1"}:
        mysql_type = f"TINYINT(1) {null_sql}"
    # Numeric float check
    else:
        num = pd.to_numeric(non_null, errors="coerce")
        if num.notna().all():
            mysql_type = f"DOUBLE {null_sql}"
        elif max_ch <= 120 and max_b <= 480:
            vlen = max(16, int(np.ceil((max_ch * 1.25) / 16) * 16))
            mysql_type = f"VARCHAR({vlen}) {null_sql}"
        elif max_b <= 65535:
            mysql_type = f"TEXT {null_sql}"
        else:
            mysql_type = f"MEDIUMTEXT {null_sql}"

    print(f"{col:<26} {blanks:>7} {max_ch:>7} {max_b:>7} {mysql_type}")
    ddl_lines.append(f"    `{col}` {mysql_type}")

print(f"\n-- Draft DDL (review before running) --\nCREATE TABLE IF NOT EXISTS `{table_name}` (\n" + ",\n".join(ddl_lines) + "\n);")
