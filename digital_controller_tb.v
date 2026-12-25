`timescale 1ns/1ps

module digital_controller_tb;

reg clk;
reg reset;
reg enable;
reg input_a;
reg input_b;

wire output_y;

integer i;
integer errors;
reg expected_output;

// DUT instantiation
digital_controller dut (
    .clk(clk),
    .reset(reset),
    .enable(enable),
    .input_a(input_a),
    .input_b(input_b),
    .output_y(output_y)
);

// Clock generation
initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

initial begin

    errors = 0;

    $display("--------------------------------------");
    $display("TASK 2 - DIGITAL CONTROLLER VALIDATION");
    $display("--------------------------------------");

    $display("Case | Expected | Observed | Result");

    // Test all 16 practice-data cases
    for (i = 0; i < 16; i = i + 1) begin

        @(negedge clk);

        {reset, enable, input_a, input_b} = i;

        expected_output =
            ((!reset) & enable & input_a & input_b);

        @(posedge clk);
        #1;

        if (output_y === expected_output)
            $display("T%02d | %b | %b | PASS",
                     i+1, expected_output, output_y);
        else begin
            errors = errors + 1;
            $display("T%02d | %b | %b | FAIL",
                     i+1, expected_output, output_y);
        end
    end

    // EXTRA-01: Missing / unknown input
    @(negedge clk);
    reset = 0;
    enable = 1;
    input_a = 1'bx;
    input_b = 1;

    expected_output = 1'bx;

    @(posedge clk);
    #1;

    if (output_y === expected_output)
        $display("EXTRA-01 Missing Input | X | X | PASS");
    else begin
        errors = errors + 1;
        $display("EXTRA-01 Missing Input | X | %b | FAIL", output_y);
    end

    // EXTRA-02: High impedance input
    @(negedge clk);
    reset = 0;
    enable = 1;
    input_a = 1;
    input_b = 1'bz;

    expected_output = 1'bx;

    @(posedge clk);
    #1;

    if (output_y === expected_output)
        $display("EXTRA-02 High Impedance | X | X | PASS");
    else begin
        errors = errors + 1;
        $display("EXTRA-02 High Impedance | X | %b | FAIL", output_y);
    end

    $display("--------------------------------------");

    if (errors == 0)
        $display("ALL 18 CHECKS PASSED");
    else
        $display("FAILED CHECKS = %0d", errors);

    $display("--------------------------------------");

    $finish;

end

endmodule
