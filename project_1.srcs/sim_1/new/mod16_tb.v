`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 11:32:10 AM
// Design Name: 
// Module Name: mod16_tb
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


module mod16_tb();

    // Declare signals
    reg  [3:0] dense_idx;
    reg  [3:0] sparse_idx;
    wire [3:0] out;

    // Instantiate the module
    mod16 uut (
        .dense_idx(dense_idx),
        .sparse_idx(sparse_idx),
        .out(out)
    );

    // Test cases
    initial begin
        $display("Testing mod16 module");
        $display("dense_idx, sparse_idx, sum, out (mod16)");

        // Test case 1: 0 + 0 = 0 ? mod16 = 0
        dense_idx = 16'd0;
        sparse_idx = 16'd0;
        #10;
        $display("%d, %d, %d, %d", dense_idx, sparse_idx, dense_idx + sparse_idx, out);

        // Test case 2: 10 + 6 = 16 ? mod16 = 0
        dense_idx = 16'd10;
        sparse_idx = 16'd6;
        #10;
        $display("%d, %d, %d, %d", dense_idx, sparse_idx, dense_idx + sparse_idx, out);

        // Test case 3: 15 + 1 = 16 ? mod16 = 0
        dense_idx = 16'd15;
        sparse_idx = 16'd1;
        #10;
        $display("%d, %d, %d, %d", dense_idx, sparse_idx, dense_idx + sparse_idx, out);

        // Test case 4: 10 + 5 = 15 ? mod16 = 15
        dense_idx = 16'd10;
        sparse_idx = 16'd5;
        #10;
        $display("%d, %d, %d, %d", dense_idx, sparse_idx, dense_idx + sparse_idx, out);

        // Test case 5: 20 + 12 = 32 ? mod16 = 0
        dense_idx = 16'd20;
        sparse_idx = 16'd12;
        #10;
        $display("%d, %d, %d, %d", dense_idx, sparse_idx, dense_idx + sparse_idx, out);

        // Test case 6: 1 + 2 = 3 ? mod16 = 3
        dense_idx = 16'd1;
        sparse_idx = 16'd2;
        #10;
        $display("%d, %d, %d, %d", dense_idx, sparse_idx, dense_idx + sparse_idx, out);
     

        $finish;
    end

endmodule