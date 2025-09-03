`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/03/2025 03:25:58 PM
// Design Name: 
// Module Name: mod_17669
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


module mod_17669
    #(parameter MOD = 17669, LENGTH = $clog2(MOD))
    (
        input   [LENGTH-1:0]  dense_idx,
        input   [LENGTH-1:0]  sparse_idx,
        output  [LENGTH-1:0]  out
    );
    
    wire [LENGTH:0] temp = dense_idx + sparse_idx;
    reg  [LENGTH-1:0] out_reg;
    
    // mod 17669
    always @(*) begin
        if (temp > LENGTH)
            out_reg = temp - LENGTH;  // Zero-extend to 16 bits
        else
            out_reg = temp[LENGTH-1:0];  // Zero-extend to 16 bits
    end
    
    assign out = out_reg;
    
endmodule
