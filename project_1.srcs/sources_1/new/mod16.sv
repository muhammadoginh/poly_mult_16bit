`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 11:22:44 AM
// Design Name: 
// Module Name: mod16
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


module mod16
    (
        input   [3:0]  dense_idx,
        input   [3:0]  sparse_idx,
        output  [3:0]  out
    );
    
    wire [4:0] temp = dense_idx + sparse_idx;
    
    // mod 16: take lower 4 bits
    assign out = temp[3:0];  // Zero-extend to 16 bits
    
endmodule
