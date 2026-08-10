```verilog
`timescale 1ns/1ps

module cpu_8bit_tb;

    reg clk;
    reg reset;

    cpu_8bit uut (
        .clk(clk),
        .reset(reset)
    );

    // Clock generation
    always #5 clk = ~clk;

    initial begin

        clk = 0;
        reset = 1;

        // Reset CPU
        #10;
        reset = 0;

        // Program memory
        // LDI 5
        uut.memory[0] = 8'h01;
        uut.memory[1] = 8'h05;

        // ADD 3
        uut.memory[2] = 8'h02;
        uut.memory[3] = 8'h03;

        // OUT
        uut.memory[4] = 8'h04;

        // HALT
        uut.memory[5] = 8'hFF;

        // Run simulation
        #100;

        $finish;
    end

    // Generate waveform
    initial begin
        $dumpfile("waveform.vcd");
        $dumpvars(0, cpu_8bit_tb);
    end

endmodule
```
