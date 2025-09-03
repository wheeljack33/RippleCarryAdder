`timescale 1ns / 1ps



module rca_32bit_duplicated(
input [31:0] a,
    input [31:0] b,
    input cin,
    output [31:0] sum,
    output cout,
    input clk,
    input rst
    );
    
    wire [7:0] sum0, sum1, sum2, sum3;
        wire cout0, cout1, cout2, cout3;
        reg [7:0] sum_reg0, sum_reg1, sum_reg2; // Pipeline registers for sums
        reg cout_reg0, cout_reg1, cout_reg2;    // Pipeline registers for carries
    
        // 8-bit RCAs
        rca_8bit rca0 (
            .a(a[7:0]),
            .b(b[7:0]),
            .cin(cin),
            .sum(sum0),
            .cout(cout0)
        );
    
        rca_8bit rca1 (
            .a(a[15:8]),
            .b(b[15:8]),
            .cin(cout_reg0),
            .sum(sum1),
            .cout(cout1)
        );
    
        rca_8bit rca2 (
            .a(a[23:16]),
            .b(b[23:16]),
            .cin(cout_reg1),
            .sum(sum2),
            .cout(cout2)
        );
    
        rca_8bit rca3 (
            .a(a[31:24]),
            .b(b[31:24]),
            .cin(cout_reg2),
            .sum(sum3),
            .cout(cout3)
        );
    
        // Pipeline registers
        always @(posedge clk or posedge rst) begin
            if (rst) begin
                sum_reg0 <= 8'h00;
                sum_reg1 <= 8'h00;
                sum_reg2 <= 8'h00;
                cout_reg0 <= 1'b0;
                cout_reg1 <= 1'b0;
                cout_reg2 <= 1'b0;
            end else begin
                sum_reg0 <= sum0;
                sum_reg1 <= sum1;
                sum_reg2 <= sum2;
                cout_reg0 <= cout0;
                cout_reg1 <= cout1;
                cout_reg2 <= cout2;
            end
        end
    
        // Output
        assign sum = {sum3, sum_reg2, sum_reg1, sum_reg0};
        assign cout = cout3;
    endmodule
    
    module rca_8bit (
        input [7:0] a,
        input [7:0] b,
        input cin,
        output [7:0] sum,
        output cout
    );
        wire [8:0] carry;
        assign carry[0] = cin;
    
        genvar i;
        generate
            for (i = 0; i < 8; i = i + 1) begin : fa
                full_adder fa (
                    .a(a[i]),
                    .b(b[i]),
                    .cin(carry[i]),
                    .sum(sum[i]),
                    .cout(carry[i+1])
                );
            end
        endgenerate
    
        assign cout = carry[8];
    endmodule
    
    module full_adder (
        input a,
        input b,
        input cin,
        output sum,
        output cout
    );
        assign sum = a ^ b ^ cin;
        assign cout = (a & b) | (b & cin) | (a & cin);
endmodule
