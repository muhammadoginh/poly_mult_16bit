`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 02:27:28 PM
// Design Name: 
// Module Name: array_reg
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


module array_reg
    #(parameter WIDTH = 16, parameter N  = 8)
    (
        input                   clk,
        input                   rstn,
        input                   load,
        input   [WIDTH-1:0]     data_in  [0:N-1],
        output  [WIDTH-1:0]     data_out [0:N-1]
    );    
    
    genvar i;
    generate
        for (i = 0; i < N; i = i + 1) begin : reg_i
            register #(WIDTH) reg_ins (
                .clk(clk),
                .rstn(rstn),
                .load(load),
                .data_in(data_in[i]),
                .data_out(data_out[i])
            );
        end
    endgenerate
endmodule
