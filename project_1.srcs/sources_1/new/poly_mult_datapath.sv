`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 11:34:42 AM
// Design Name: 
// Module Name: poly_mult_datapath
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


module poly_mult_datapath
    #(parameter NUM_SPARSE_IDX = 3)
    (
        input           clk,
        input           rstn,
        input           dense_ld,
        input           sparse_ld,
        input           dense_done,
        input   [15:0]  dense,
        input   [3:0]   sparse_idx [0:NUM_SPARSE_IDX-1],
        input   [3:0]   j,          // index for dense
        input   [3:0]   i,          // index for sparse
        output  [15:0]  out
    );
    
    wire [0:15]     dense_reg;
    wire [3:0]      sparse_idx_reg [0:NUM_SPARSE_IDX-1];
    
    reg [0:15]      shifted;
    wire [3:0]      idx_calc;
    
    reg  [15:0]     result_reg;
    
    // Register instances
    register #(16) R1(
        .clk(clk),
        .rstn(rstn),
        .load(dense_ld),
        .data_in(dense),
        .data_out(dense_reg)
    );  
    
    array_reg #(4, NUM_SPARSE_IDX) array_R2(
        .clk(clk),
        .rstn(rstn),
        .load(sparse_ld),
        .data_in(sparse_idx),
        .data_out(sparse_idx_reg)
    );  
    
    mod16 mod_idx_unit (
        .dense_idx(j),
        .sparse_idx(sparse_idx_reg[i][3:0]),
        .out(idx_calc)
    );
    

    // shifted[idx_calc] = dense_reg[j], all other bits = 0
    always @(posedge clk) begin
        if (!rstn) begin
            shifted <= 0;
        end else if (dense_ld) begin
            shifted <= 0;
        end else begin
            shifted[idx_calc] <= dense_reg[j];
        end
    end
    
    // Accumulate result
    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            result_reg <= 16'd0;
        end else if (dense_ld) begin
            result_reg <= 16'd0;
        end else if (dense_done) begin
            result_reg <= result_reg ^ shifted;
        end
    end
    
    assign out = result_reg;

endmodule
