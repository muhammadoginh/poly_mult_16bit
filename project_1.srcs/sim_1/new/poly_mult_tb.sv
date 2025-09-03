`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 02:58:28 PM
// Design Name: 
// Module Name: poly_mult_tb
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


module poly_mult_tb();
    // Parameters
    parameter NUM_SPARSE_IDX = 3;
    parameter CLK_PERIOD = 4;

    // Signals
    reg           clk;
    reg           rstn;
    reg           start;
    reg  [15:0]   dense;
    reg  [3:0]    sparse_idx [0:NUM_SPARSE_IDX-1];
    wire [15:0]   out;
    wire          done;

    // Instantiate the module under test
    poly_mult #(.NUM_SPARSE_IDX(NUM_SPARSE_IDX)) uut (
        .clk(clk),
        .rstn(rstn),
        .start(start),
        .dense(dense),
        .sparse_idx(sparse_idx),
        .out(out),
        .done(done)
    );

    // Clock generation
    always begin
        # (CLK_PERIOD/2);
        clk = ~clk;
    end

    // Test stimulus
    initial begin
        // Initialize signals
        clk = 1;
        rstn = 0;
        start = 0;
        dense = 16'd0;
        
        // Initialize sparse indices
        sparse_idx[0] = 16'd0;
        sparse_idx[1] = 16'd0;
        sparse_idx[2] = 16'd0;

        $display("=== Polynomial Multiplication Testbench ===");
        $display("Time\tStart\tRstn\tDense\tSparse[0]\tSparse[1]\tSparse[2]\tOut\t\tDone");

        // Apply reset
        #8;
        rstn = 1;
        #4;

        // Test Case 1: Simple example
        
        dense = 16'b1111_0000_0000_0000;
        sparse_idx[0] = 16'd0;
        sparse_idx[1] = 16'd4;
        sparse_idx[2] = 16'd8;

        start = 1;
        #4;
        start = 0;

        // Wait for completion
        wait(done);
        #8;
        
        $display("Result: %b (%d)", out, out);
        $display("Test 1 completed.\n");
        
        
        // Test Case 2: Different pattern
        #4;
        dense = 16'b1010_1010_1010_1011;  // Example dense vector 43690
        sparse_idx[0] = 16'd2;
        sparse_idx[1] = 16'd5;
        sparse_idx[2] = 16'd14;

        start = 1;
        #4;
        start = 0;

        wait(done);
        #8;
        
        $display("Result: %b (%d)", out, out);
        $display("Test 2 completed.\n");

        // Finish simulation
        #40;
        $display("Simulation finished.");
        $finish;
    end

    // Monitor signals
    always @(posedge clk) begin
        $display("%0t\t%b\t%b\t%b\t%0d\t\t%0d\t\t%0d\t\t%b\t%d", 
                 $time, start, rstn, dense, sparse_idx[0], sparse_idx[1], sparse_idx[2], out, done);
    end

    // Timeout to prevent infinite simulation
    initial begin
        #10000 $display("Timeout - Simulation stopped.");
        $finish;
    end
endmodule
