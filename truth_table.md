# Truth table — Digital controller (Task 1: Specify logic)

Logic: `y = (~reset) & enable & input_a & input_b`

| case_id | reset | enable | input_a | input_b | y |
|---|---|---|---|---|---|
| T01 | 0 | 0 | 0 | 0 | **0** |
| T02 | 0 | 0 | 0 | 1 | **0** |
| T03 | 0 | 0 | 1 | 0 | **0** |
| T04 | 0 | 0 | 1 | 1 | **0** |
| T05 | 0 | 1 | 0 | 0 | **0** |
| T06 | 0 | 1 | 0 | 1 | **0** |
| T07 | 0 | 1 | 1 | 0 | **0** |
| T08 | 0 | 1 | 1 | 1 | **1** |
| T09 | 1 | 0 | 0 | 0 | **0** |
| T10 | 1 | 0 | 0 | 1 | **0** |
| T11 | 1 | 0 | 1 | 0 | **0** |
| T12 | 1 | 0 | 1 | 1 | **0** |
| T13 | 1 | 1 | 0 | 0 | **0** |
| T14 | 1 | 1 | 0 | 1 | **0** |
| T15 | 1 | 1 | 1 | 0 | **0** |
| T16 | 1 | 1 | 1 | 1 | **0** |

Only one of the 16 combinations asserts the output: reset=0, enable=1, input_a=1, input_b=1 (T08). Reset is dominant — whenever reset=1, y=0 regardless of the other inputs. Likewise enable=0 forces y=0.
