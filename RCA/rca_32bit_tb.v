`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 27.03.2025 22:21:14
// Design Name: 
// Module Name: rca_32bit_tb
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module rca_32bit_tb;
    reg [31:0] a, b;
    reg cin;
    wire [31:0] sum;
    wire cout;

    rca_32bit dut (.a(a), .b(b), .cin(cin), .sum(sum), .cout(cout));

    initial begin
        $dumpfile("rca_32bit.vcd");
        $dumpvars(0, rca_32bit_tb);
        a = 32'h00000000; b = 32'h00000000; cin = 0; #10;
        a = 32'hFFFFFFFF; b = 32'h00000001; cin = 0; #10;
        a = 32'hAAAA5555; b = 32'h5555AAAA; cin = 1; #10;
        a = 32'h12345678; b = 32'h87654321; cin = 0; #10;  // More patterns
        a = 32'h0F0F0F0F; b = 32'hF0F0F0F0; cin = 1; #10;
        $finish;
    end
endmodule