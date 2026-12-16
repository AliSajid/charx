#!/usr/bin/env python3

import json
import os
import subprocess
import sys
from pathlib import Path

DOCS_DIR = Path(__file__).resolve().parents[1]
ROOT_DIR = DOCS_DIR.parent.parent
MANIFEST = ROOT_DIR / "Cargo.toml"
OUTPUT_FILE = DOCS_DIR / "src" / "data" / "generated-examples.json"

FAILING_FEATURE = "std-char-compile"
EXPECTED_ERROR_CODE = "E0631"

# Cargo summary lines that describe the build, not the example's diagnostic.
NOISE_PREFIXES = (
    "error: could not compile",
    "warning: build failed, waiting for other jobs",
)

ENV = os.environ.copy()
ENV["CARGO_TERM_COLOR"] = "never"
ENV["RUSTC_COLOR"] = "never"


def run_command(args, *, cwd=ROOT_DIR):
    return subprocess.run(
        args,
        cwd=cwd,
        env=ENV,
        text=True,
        capture_output=True,
        check=False,
    )


def clean_diagnostics(stderr):
    lines = [
        line
        for line in stderr.splitlines()
        if not line.startswith(NOISE_PREFIXES)
    ]
    return "\n".join(lines).strip()


def run_successful_example(name):
    result = run_command([
        "cargo",
        "run",
        "--quiet",
        "--manifest-path",
        str(MANIFEST),
        "--example",
        name,
    ])

    if result.returncode != 0:
        print(f"Example {name!r} failed to run.", file=sys.stderr)
        print(result.stderr, file=sys.stderr)
        raise SystemExit(result.returncode)

    return {
        "id": name,
        "status": "success",
        "output": result.stdout.rstrip(),
        "diagnostics": result.stderr.rstrip(),
    }


def run_expected_failure(name):
    result = run_command([
        "cargo",
        "build",
        "--quiet",
        "--manifest-path",
        str(MANIFEST),
        "--example",
        name,
        "--features",
        FAILING_FEATURE,
    ])

    if result.returncode == 0:
        print(
            f"Example {name!r} unexpectedly compiled. "
            "The documentation example may need updating.",
            file=sys.stderr,
        )
        raise SystemExit(1)

    if EXPECTED_ERROR_CODE not in result.stderr:
        print(
            f"Example {name!r} failed, but not with {EXPECTED_ERROR_CODE}. "
            "Full output follows.",
            file=sys.stderr,
        )
        print(result.stderr, file=sys.stderr)
        raise SystemExit(1)

    return {
        "id": name.replace("_", "-"),
        "status": "compile-error",
        "output": result.stdout.rstrip(),
        "diagnostics": clean_diagnostics(result.stderr),
    }


def main():
    examples = [
        run_expected_failure("std-predicate"),
        run_successful_example("closure-adapter"),
        run_successful_example("charx-predicate"),
    ]

    payload = {
        "examples": examples,
    }

    OUTPUT_FILE.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT_FILE.write_text(
        json.dumps(payload, indent=2, ensure_ascii=False) + "\n",
        encoding="utf-8",
    )

    print(f"Generated {OUTPUT_FILE.relative_to(ROOT_DIR)}")


if __name__ == "__main__":
    main()
