#!/usr/bin/env bash
# Run from a trusted checkout after obtaining the Mathlib cache on Linux.
# Match the kernel set in the Palomar starter. Keep the submitted JSON clean.
# https://github.com/PalomarRegistry/PalomarTemplate/blob/main/scripts/verify-comparator.sh
set -euo pipefail
cd "$(dirname "$0")/.."
command -v bwrap >/dev/null || { echo "Linux bubblewrap is required." >&2; exit 1; }
python3 - "$(lean --print-prefix)" <<'PY'
import json
from pathlib import Path
import subprocess
import sys
import tempfile

tools = Path(sys.argv[1]) / "bin"
spec = json.loads(Path("comparator.json").read_text(encoding="utf-8"))
if "external_kernels" in spec:
    sys.exit("Palomar forbids external_kernels in the submitted comparator.json.")
spec.pop("enable_nanoda", None)
spec["external_kernels"] = {
    "nanoda": [str(tools / "nanoda_bin")],
    "con-ron": [str(tools / "con-ron")],
}
with tempfile.TemporaryDirectory() as scratch:
    config = Path(scratch) / "kernels.json"
    config.write_text(json.dumps(spec), encoding="utf-8")
    subprocess.run([str(tools / "lake"), "comparator", "--config", str(config)], check=True)
PY
