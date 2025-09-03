`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 11:52:12 AM
// Design Name: 
// Module Name: poly_mult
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


module poly_mult
    #(parameter NUM_SPARSE_IDX = 3)
    (
        input           clk,
        input           rstn,
        input           start,
        input   [15:0]  dense,
        input   [3:0]   sparse_idx [0:NUM_SPARSE_IDX-1],
        output  [15:0]  out,
        output          done
    );
    
    // wiring
    wire    [3:0]   j;          // index for dense
    wire    [3:0]   i;          // index for sparse
    
    wire            dense_ld;
    wire            sparse_ld;
    
    wire            dense_done;
    
    poly_mult_datapath poly_mult_datapath_unit (
        .clk(clk),
        .rstn(rstn),
        .dense_ld(dense_ld),
        .sparse_ld(sparse_ld),
        .dense_done(dense_done),
        .dense(dense),
        .sparse_idx(sparse_idx),
        .j(j),          // index for dense
        .i(i),          // index for sparse
        .out(out)
    );
    
    poly_mult_controller poly_mult_controller_unit (
        .clk(clk),
        .rstn(rstn),
        .start(start),
        .dense_done(dense_done),
        .dense_ld(dense_ld),
        .sparse_ld(sparse_ld),
        .j(j),
        .i(i),
        .done(done)
    );
    
    
endmodule
