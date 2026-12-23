#!/usr/bin/env python3
"""Validate labels.json and check that issue forms use only labels it defines."""

import json
import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent


def main() -> int:
    errors = []
    labels = json.loads((ROOT / "labels.json").read_text(encoding="utf-8"))
    names = [label["name"].lower() for label in labels]
    errors += [f"duplicate label: {name}" for name in sorted({n for n in names if names.count(n) > 1})]
    for label in labels:
        if not re.fullmatch(r"[0-9a-f]{6}", label["color"]):
            errors.append(f"{label['name']}: color must be six lowercase hex digits")
        if len(label["description"]) > 100:
            errors.append(f"{label['name']}: description is over GitHub's 100 characters")
    for form in sorted((ROOT / ".github/ISSUE_TEMPLATE").glob("*.yml")):
        for group in re.findall(r"^labels: \[(.*)\]", form.read_text(encoding="utf-8"), re.M):
            for name in re.findall(r'"([^"]+)"', group):
                if name.lower() not in names:
                    errors.append(f"{form.name}: unknown label {name}")
    print("\n".join(errors) or f"{len(labels)} labels, issue forms match")
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main())
