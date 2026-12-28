// Self-checking testbench for the combinational digital_controller core.
// Exhaustively checks all 16 input combinations against
//   y = (~reset) & enable & input_a & input_b
// Run with any Verilog simulator, e.g.:
//   iverilog -o sim src/digital_controller.v src/digital_controller_tb.v && vvp sim

`timescale 1ns/1ps

module digital_controller_tb;
    reg  reset, enable, input_a, input_b;
    wire y;
    integer i;
    integer errors;
    reg expected;

    digital_controller dut (
        .reset   (reset),
        .enable  (enable),
        .input_a (input_a),
        .input_b (input_b),
        .y       (y)
    );

    initial begin
        errors = 0;
        $display("reset enable input_a input_b | y expected");
        for (i = 0; i < 16; i = i + 1) begin
            {reset, enable, input_a, input_b} = i[3:0];
            #10;
            expected = (~reset) & enable & input_a & input_b;
            $display("  %b      %b       %b       %b    | %b    %b",
                     reset, enable, input_a, input_b, y, expected);
            if (y !== expected) begin
                errors = errors + 1;
                $display("MISMATCH at i=%0d", i);
            end
        end
        if (errors == 0)
            $display("PASS: all 16 combinations match");
        else
            $display("FAIL: %0d mismatches", errors);
        $finish;
    end
endmodule
