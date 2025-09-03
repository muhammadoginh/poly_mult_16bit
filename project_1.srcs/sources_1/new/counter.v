`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 11:37:02 AM
// Design Name: 
// Module Name: counter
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


module counter #(
    parameter WIDTH = 4
)(
    input               clk,
    input               rstn,
    input               load,
    input               en,      // counting when high
    input  [WIDTH-1:0]  count_to,
    output [WIDTH-1:0]  count_out,
    output              done        // Asserted high when count reaches COUNT_TO
);

    reg [WIDTH-1:0] count;
    wire [WIDTH-1:0] count_to_reg;
    reg done_reg;
    
    register #(WIDTH) R1(
        .clk(clk),
        .rstn(rstn),
        .load(load),
        .data_in(count_to),
        .data_out(count_to_reg)
    );  

    // sequential
    always @(posedge clk or negedge rstn) begin
        if (~rstn) begin
            count    <= 0;
            done_reg <= 0;
        end else if (load) begin
            count    <= 0;
            done_reg <= 0;
        end
        else begin
            if (count < count_to_reg) begin
                if (en)
                    count <= count + 1'b1;
            end else
                done_reg <= 1;
        end
    end

    assign done = done_reg;
    assign count_out = count;

endmodule
