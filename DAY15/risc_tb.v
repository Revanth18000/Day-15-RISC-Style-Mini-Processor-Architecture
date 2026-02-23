module tb_risc;

    reg clk = 0;
    reg reset = 1;
    wire [7:0] ACC;

    risc_mini_cpu DUT (
        .clk(clk),
        .reset(reset),
        .ACC(ACC)
    );

    always #5 clk = ~clk;

    initial begin
        #10 reset = 0;
        #200 $finish;
    end

endmodule