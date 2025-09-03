`timescale 1ns / 1ps


module rca_32bit_duplicated_tb;
    reg [31:0] a, b;
    reg cin, clk, rst;
    wire [31:0] sum;
    wire cout;

    rca_32bit_duplicated dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout), .clk(clk), .rst(rst));

    initial begin
        clk = 0;
        forever #20 clk = ~clk;  // 25 MHz (40 ns period)
    end

    initial begin
        $dumpfile("rca_32bit_duplicated.vcd");
        $dumpvars(0, rca_32bit_duplicated_tb);
        rst = 1; a = 32'h0; b = 32'h0; cin = 0; #40;
        rst = 0; #160;  // Wait 4 cycles for pipeline
        a = 32'h00000000; b = 32'h00000000; cin = 0; #160;
        a = 32'hFFFFFFFF; b = 32'h00000001; cin = 0; #160;
        a = 32'hAAAA5555; b = 32'h5555AAAA; cin = 1; #160;
        a = 32'h12345678; b = 32'h87654321; cin = 0; #160;
        a = 32'h0F0F0F0F; b = 32'hF0F0F0F0; cin = 1; #160;
        $finish;
    end
endmodule