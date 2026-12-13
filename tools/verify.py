#!/usr/bin/env python3
"""Check the deadline slice against the pinned corpus and skeleton.

Re-parses ``text.md``, compares the result with ``data/deadlines.json`` and
``TspkDeadlines/Generated.lean``, and checks the SHA-256 of ``source.htm``.
The numeric proofs are ``lake build``.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import build_deadlines as deadlines


def main() -> None:
    corpus = Path(sys.argv[1]) if len(sys.argv) > 1 else deadlines.DEFAULT_CORPUS
    skeleton = Path(sys.argv[2]) if len(sys.argv) > 2 else deadlines.DEFAULT_SKELETON
    fresh = deadlines.build(corpus, skeleton)
    saved_path = deadlines.ROOT / "data" / "deadlines.json"
    saved = deadlines.json.loads(saved_path.read_text(encoding="utf-8"))
    if fresh != saved:
        raise SystemExit("data/deadlines.json does not match a fresh parse")
    generated_path = deadlines.ROOT / "TspkDeadlines" / "Generated.lean"
    if deadlines.emit_lean(fresh) != generated_path.read_text(encoding="utf-8"):
        raise SystemExit("TspkDeadlines/Generated.lean does not match a fresh parse")
    paths = list((deadlines.ROOT / "TspkDeadlines").rglob("*.lean"))
    paths.append(deadlines.ROOT / "TspkDeadlines.lean")
    for path in paths:
        text = path.read_text(encoding="utf-8")
        if re.search(r"\b(sorry|admit|native_decide)\b", text):
            raise SystemExit(f"sorry, admit, or native_decide in {path}")
    print("verify ok")
    print(fresh["corpusCommit"])
    print(fresh["counts"])


if __name__ == "__main__":
    main()
