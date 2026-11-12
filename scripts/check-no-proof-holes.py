#!/usr/bin/env python3
"""Static guard only; challenge sorry placeholders are intentionally excluded."""
from pathlib import Path
import re
import sys
root = Path(__file__).resolve().parent.parent
files = [root / "AsteroidPairs.lean", *sorted((root / "AsteroidPairs").rglob("*.lean"))]
bad = []
for file in files:
    for n, line in enumerate(file.read_text().splitlines(), 1):
        if re.search(r"\b(?:sorry|admit|axiom)\b", line):
            bad.append(f"{file.relative_to(root)}:{n}: prohibited proof token")
if bad:
    print("\n".join(bad), file=sys.stderr)
    sys.exit(1)
print(f"Checked {len(files)} substantive Lean files for proof holes.")
