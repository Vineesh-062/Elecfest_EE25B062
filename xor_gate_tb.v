`timescale 1ns/1ps

module xor_gate_tb;

    // Inputs
    reg a, b, c, d;

    // Outputs
    wire out;
    wire ref;

    // Instantiate DUT (Design Under Test)
    xor_gate uut (
        .a(a),
        .b(b),
        .c(c),
        .d(d),
        .y(out)
    );

    // Reference model (golden output)
    assign ref = a ^ b ^ c ^ d;

    integer i;

    initial begin
        // Dump waveform
        $dumpfile("xor_gate.vcd");
        $dumpvars(0, xor_gate_tb);

        // Apply all 16 combinations
        for (i = 0; i < 16; i = i + 1) begin
            {a, b, c, d} = i;   // Assign bits of i to inputs
            #10;

            // Check mismatch
            if (out !== ref) begin
                $display("Mismatch at time %0t: a=%b b=%b c=%b d=%b | out=%b ref=%b",
                          $time, a, b, c, d, out, ref);
            end
            
        end

        
        $finish;
    end

endmodule