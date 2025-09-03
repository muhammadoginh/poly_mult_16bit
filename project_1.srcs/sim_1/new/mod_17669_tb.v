`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2025 03:34:41 PM
// Design Name: 
// Module Name: mod_17669_tb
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


module mod_17669_tb();

    // Parameters
    parameter MOD = 17669;
    parameter LENGTH = $clog2(MOD);
    
    // Signals
    reg  [LENGTH-1:0] dense_idx;
    reg  [LENGTH-1:0] sparse_idx;
    wire [LENGTH-1:0] out;
    
    // Instantiate the module under test
    mod_17669 #(.MOD(MOD), .LENGTH(LENGTH)) uut (
        .dense_idx(dense_idx),
        .sparse_idx(sparse_idx),
        .out(out)
    );
    
    integer i;
    integer sum, expected;
    // Test stimulus
    initial begin
        
        
        $display("=== Random Testing mod_17669 Module ===");
        $display("Length = %d", LENGTH);
        
        // Initialize
        dense_idx = 0;
        sparse_idx = 0;
        
        // Test 100 random combinations
        for (i = 0; i < 100; i = i + 1) begin
            // Generate random values (scaled down for simulation)
            dense_idx = {$random} % LENGTH;
            sparse_idx = {$random} % LENGTH;
            
            #1;
            
            sum = dense_idx + sparse_idx;
            expected = sum % LENGTH;
            
            if (out !== expected) begin
                $display("ERROR at time %0t: dense=%0d, sparse=%0d, sum=%0d, out=%0d, expected=%0d", 
                         $time, dense_idx, sparse_idx, sum, out, expected);
            end else begin
                $display("PASS: dense=%0d, sparse=%0d, out=%0d", dense_idx, sparse_idx, out);
            end
        end
        
        // Edge cases
        $display("=== Edge Case Testing ===");
        
        // Maximum values
        dense_idx = LENGTH - 1;
        sparse_idx = LENGTH - 1;
        #1;
        sum = dense_idx + sparse_idx;
        expected = sum % LENGTH;
        $display("Max values: sum=%0d, out=%0d, expected=%0d", sum, out, expected);
        
        $display("=== Random Testbench completed ===");
        $finish;
    end

endmodule