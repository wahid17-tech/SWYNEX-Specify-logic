# SWYNEX-Specify-logic

**VLSI Design Internship — Task 1: Specify logic**
Simulated Digital controller project. All inputs are synthetic practice data
supplied with the task; no real client, student, or customer data is used.

## Objective

Specify the logic of a digital controller from the supplied practice data:
write the truth table, state clock/reset assumptions, validate the result,
and document assumptions, decisions, and limitations so a reviewer can
reproduce the work.

## Specified logic

The practice data (`data/practice-data.csv`, 16 cases) is matched exactly by:

```
y = (~reset) & enable & input_a & input_b
```

In words: the output is 1 only when reset is **not** asserted, the
controller is enabled, and **both** data inputs are 1. Every other
combination gives 0. This is a 4-input AND with an inverted (active-high)
reset input.

- `reset` — active-high and dominant: `reset = 1` forces `y = 0`
  regardless of `enable`, `input_a`, and `input_b` (cases T09–T16).
- `enable` — active-high gate: `enable = 0` forces `y = 0` (T01–T04).
- `input_a`, `input_b` — binary data inputs; both must be 1 (only T08
  asserts the output).

The full 16-row truth table is in [`truth_table.md`](truth_table.md) and
[`truth_table.csv`](truth_table.csv).

## Clock / reset assumptions

- The supplied practice data has **no clock field**, so the specified
  behaviour is the **combinational core** above: `y` responds to input
  changes after normal gate propagation delay, with no clock involved.
- Reset is assumed **active-high** (asserted = 1), consistent with the
  practice data.
- If a clocked output is required, `src/digital_controller.v` also
  provides a registered wrapper (`digital_controller_reg`) with these
  assumptions: rising-edge clock, **asynchronous active-high reset**
  (output clears immediately when `reset = 1`, without waiting for a
  clock edge), and the registered output samples the combinational
  result on each rising edge, so it appears one cycle after the inputs.
- Inputs are assumed clean binary signals (0/1). Metastability,
  synchronisation of asynchronous inputs, timing closure, and
  don't-care conditions are out of scope for this specification task.

## Workflow (original input → output)

1. Read the task brief, learning guide, `data-dictionary.csv`, and
   `practice-data.csv` (kept unchanged in `data/`).
2. Observed that `expected_output = 1` in exactly one of 16 cases
   (T08: reset=0, enable=1, input_a=1, input_b=1) and derived the
   Boolean equation above.
3. Wrote the truth table (`truth_table.md` / `truth_table.csv`).
4. Implemented the logic in Verilog (`src/digital_controller.v`) with a
   self-checking exhaustive testbench (`src/digital_controller_tb.v`).
5. Validated with a Python model (`scripts/validate.py`) against all 16
   practice cases, plus missing-input and constraint-violation cases.
   Results are in `outputs/validation_results.csv`,
   `outputs/validation_log.txt`, and `validation/validation.csv`.

## Validation evidence

- **Exhaustive practice-data check: 16/16 cases match** `expected_output`
  (see `outputs/validation_log.txt`).
- Normal case (T08), reset-dominance case (T16), and enable-off case
  (T04) all pass.
- Missing input (`input_b` empty) is **rejected with an error**, not
  silently replaced with 0.
- Constraint violation (non-binary `input_a = 2`) is **rejected with an
  error**.
- See `validation/validation.csv` for expected vs. observed results with
  evidence references for each case.

## How to reproduce

```bash
python3 scripts/validate.py
# Practice data: 16/16 cases match expected_output
```

Optional HDL simulation with any Verilog simulator, e.g. Icarus Verilog:

```bash
iverilog -o sim src/digital_controller.v src/digital_controller_tb.v && vvp sim
# PASS: all 16 combinations match
```

## Repository contents

| Path | Contents |
|---|---|
| `truth_table.md` / `truth_table.csv` | 16-row truth table (main deliverable) |
| `src/digital_controller.v` | Verilog: combinational core + registered wrapper |
| `src/digital_controller_tb.v` | Self-checking exhaustive testbench |
| `scripts/validate.py` | Python validation model |
| `data/` | Supplied synthetic inputs, unchanged |
| `validation/validation.csv` | Filled validation template (expected/observed/evidence) |
| `outputs/` | Generated validation results and log |
| `docs/linkedin_post.md` | Draft explanation post for submission |

## Assumptions, decisions, and limitations

- Only supplied synthetic inputs were used; no external or licensed data
  was needed, and no credentials or personal information are included.
- The equation was inferred from the 16 supplied cases, which cover all
  input combinations, so the specification is fully determined — there
  are no don't-care rows.
- The design is a specification-level model: no synthesis, timing,
  power, or physical-design analysis was performed, and the Verilog was
  validated by exhaustive logic checking against the practice data
  rather than on hardware.
- If the real controller later needs a different reset polarity,
  synchronous reset, or a clocked output, the registered wrapper and
  assumptions above are the points to revisit.
