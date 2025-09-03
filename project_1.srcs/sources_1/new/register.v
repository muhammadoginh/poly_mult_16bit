`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 01:54:45 PM
// Design Name: 
// Module Name: register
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


module register
    #(parameter WIDTH = 16)
    (
        input                       clk,
        input                       rstn,
        input                       load,
        input       [WIDTH - 1:0]  data_in,
        output reg  [WIDTH - 1:0]  data_out
    );
    
    always @(posedge clk or negedge rstn) begin
        if (~rstn)
            data_out <= 0;
        else if (load)
            data_out <= data_in;
    end
    
endmodule