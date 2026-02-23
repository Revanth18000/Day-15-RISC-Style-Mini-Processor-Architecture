module risc_mini_cpu (
    input clk,
    input reset,
    output reg [7:0] ACC
);

    reg [3:0] PC;
    reg [7:0] IR;

    wire [3:0] opcode  = IR[7:4];
    wire [3:0] operand = IR[3:0];

    // Instruction types
    parameter ADD   = 4'b0001;
    parameter SUB   = 4'b0010;
    parameter LOAD  = 4'b0011;
    parameter STORE = 4'b0100;

    // Program memory
    reg [7:0] program [0:15];

    // Data memory (small RAM)
    reg [7:0] data_mem [0:15];

    initial begin
        program[0] = 8'b0011_0010; // LOAD 2
        program[1] = 8'b0001_0001; // ADD 1
        program[2] = 8'b0100_0011; // STORE 3
        data_mem[2] = 8'd5;
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            PC <= 0;
            ACC <= 0;
        end else begin

            // FETCH
            IR <= program[PC];
            PC <= PC + 1;

            // EXECUTE (RISC style)
            case(opcode)

                ADD:   ACC <= ACC + operand;

                SUB:   ACC <= ACC - operand;

                LOAD:  ACC <= data_mem[operand];

                STORE: data_mem[operand] <= ACC;

            endcase

        end
    end

endmodule