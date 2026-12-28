# Draft LinkedIn explanation post (Task 1)

Attach a screenshot of the truth table (truth_table.md) or the validation
log (outputs/validation_log.txt), and link the public GitHub repository.

---

Task 1 of my VLSI Design Internship at @SWYNEX Technologies: Specify logic ✅

For a simulated Digital controller, I worked from the supplied practice
data (16 cases covering every input combination) and specified the logic:

y = (~reset) & enable & input_a & input_b

The output asserts only when reset is not active, the controller is
enabled, and both inputs are 1 — reset is dominant, so reset=1 always
forces the output to 0.

What I delivered:
• A complete 16-row truth table
• Clock/reset assumptions (combinational core; optional rising-edge
  registered version with asynchronous active-high reset)
• A Verilog implementation with a self-checking exhaustive testbench
• Validation evidence: 16/16 practice cases pass, plus missing-input and
  constraint-violation cases that are correctly rejected

Full project: https://github.com/wahid17-tech/SWYNEX-Specify-logic

#SWYNEX #Internship #VLSI #DigitalDesign #Verilog
