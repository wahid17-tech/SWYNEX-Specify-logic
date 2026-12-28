#!/usr/bin/env python3
"""Validate the specified logic against the supplied practice data.

Logic: y = (not reset) and enable and input_a and input_b
All inputs must be binary (0 or 1). Missing or non-binary values are
rejected with an error instead of being silently replaced.

Usage:  python3 scripts/validate.py
Writes: outputs/validation_results.csv and outputs/validation_log.txt
"""
import csv
import pathlib
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
FIELDS = ["reset", "enable", "input_a", "input_b"]


def controller(reset, enable, input_a, input_b):
    values = {"reset": reset, "enable": enable,
              "input_a": input_a, "input_b": input_b}
    for name, value in values.items():
        if value is None or value == "":
            raise ValueError(f"missing input: {name}")
        if value not in (0, 1):
            raise ValueError(f"constraint violation: {name}={value!r} is not binary (0/1)")
    return int((not reset) and enable and input_a and input_b)


def parse(value):
    if value is None or value.strip() == "":
        return None
    return int(value)


def main():
    rows = list(csv.DictReader(open(ROOT / "data" / "practice-data.csv", newline="")))
    results, log = [], []
    passed = 0
    for row in rows:
        observed = controller(*(parse(row[f]) for f in FIELDS))
        expected = int(row["expected_output"])
        ok = observed == expected
        passed += ok
        results.append({**row, "observed_output": observed,
                        "pass_fail": "PASS" if ok else "FAIL"})
        log.append(f"{row['case_id']}: reset={row['reset']} enable={row['enable']} "
                   f"input_a={row['input_a']} input_b={row['input_b']} "
                   f"expected={expected} observed={observed} "
                   f"{'PASS' if ok else 'FAIL'}")

    # Extra validation cases required by the brief:
    # missing input and constraint violation must be rejected, not guessed.
    extra = []
    try:
        controller(0, 1, 1, None)
        extra.append("missing-input case: FAIL (no error raised)")
    except ValueError as e:
        extra.append(f"missing-input case: PASS (rejected: {e})")
    try:
        controller(0, 1, 2, 1)
        extra.append("constraint-violation case: FAIL (no error raised)")
    except ValueError as e:
        extra.append(f"constraint-violation case: PASS (rejected: {e})")

    summary = f"Practice data: {passed}/{len(rows)} cases match expected_output"
    log += ["", summary, *extra]

    out = ROOT / "outputs"
    out.mkdir(exist_ok=True)
    with open(out / "validation_results.csv", "w", newline="") as f:
        writer = csv.DictWriter(f, fieldnames=list(results[0].keys()))
        writer.writeheader()
        writer.writerows(results)
    (out / "validation_log.txt").write_text("\n".join(log) + "\n")
    print("\n".join(log))
    return 0 if passed == len(rows) and all("PASS" in e for e in extra) else 1


if __name__ == "__main__":
    sys.exit(main())
