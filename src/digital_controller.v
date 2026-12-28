// Digital controller - Task 1: Specify logic
// Simulated / synthetic practice design. No real client data.
//
// Combinational core specification (derived from supplied practice-data.csv):
//   y = (~reset) & enable & input_a & input_b
//
// reset  : active-high, dominates all other inputs (y = 0 when reset = 1)
// enable : active-high gate (y = 0 when enable = 0)
// input_a, input_b : binary data inputs, both must be 1 for y = 1

module digital_controller (
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output wire y
);
    assign y = (~reset) & enable & input_a & input_b;
endmodule

// Optional registered wrapper, if the controller output must be clocked.
// Assumptions:
//   - Rising-edge clocked.
//   - Asynchronous, active-high reset: y_reg clears immediately when
//     reset = 1, without waiting for a clock edge.
//   - When reset = 0, y_reg samples the combinational result on each
//     rising clock edge, so the registered output appears one clock
//     cycle after the inputs are applied.
//   - The supplied practice data has no clock field, so the truth table
//     in this repository specifies the combinational core above.
module digital_controller_reg (
    input  wire clk,
    input  wire reset,
    input  wire enable,
    input  wire input_a,
    input  wire input_b,
    output reg  y_reg
);
    wire y_comb;

    digital_controller core (
        .reset   (reset),
        .enable  (enable),
        .input_a (input_a),
        .input_b (input_b),
        .y       (y_comb)
    );

    always @(posedge clk or posedge reset) begin
        if (reset)
            y_reg <= 1'b0;
        else
            y_reg <= y_comb;
    end
endmodule
