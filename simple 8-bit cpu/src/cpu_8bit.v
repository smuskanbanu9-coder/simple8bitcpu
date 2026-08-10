```verilog
`timescale 1ns/1ps

module cpu_8bit (
    input  wire clk,
    input  wire reset
);

    reg [7:0] memory [0:255];

    reg [7:0] accumulator;
    reg [7:0] program_counter;
    reg [7:0] instruction_register;

    reg halted;

    wire [7:0] opcode = instruction_register;

    always @(posedge clk) begin

        if (reset) begin
            accumulator       <= 8'h00;
            program_counter   <= 8'h00;
            instruction_register <= 8'h00;
            halted             <= 1'b0;
        end

        else if (!halted) begin

            // Fetch
            instruction_register <= memory[program_counter];
            program_counter <= program_counter + 1;

            // Execute previous instruction
            case (instruction_register)

                8'h00: begin
                    // NOP
                end

                8'h01: begin
                    // LDI: Load immediate value
                    accumulator <= memory[program_counter];
                    program_counter <= program_counter + 1;
                end

                8'h02: begin
                    // ADD
                    accumulator <= accumulator + memory[program_counter];
                    program_counter <= program_counter + 1;
                end

                8'h03: begin
                    // SUB
                    accumulator <= accumulator - memory[program_counter];
                    program_counter <= program_counter + 1;
                end

                8'h04: begin
                    // OUT
                    $display("Accumulator = %h", accumulator);
                end

                8'hFF: begin
                    // HLT
                    halted <= 1'b1;
                    $display("CPU Halted");
                end

                default: begin
                    $display("Unknown instruction: %h",
                             instruction_register);
                end

            endcase
        end
    end

endmodule
```
