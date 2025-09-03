`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 09/02/2025 12:11:05 PM
// Design Name: 
// Module Name: poly_mult_controller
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


module poly_mult_controller
    (
        input               clk,
        input               rstn,
        input               start,
        output  reg         dense_done,
        output  reg         dense_ld,
        output  reg         sparse_ld,
        output      [3:0]   j,          // count_out_dense_idx
        output      [3:0]   i,          // count_out_sparse_idx
        output              done
    );

    reg [3:0] state, next_state;
    
    reg en_sparse_idx_counter;
    reg en_dense_idx_counter;
    
    reg load_sparse_idx_counter;
    reg load_dense_idx_counter;
    
    // State definitions
    localparam IDLE         = 4'b0000;
    localparam LOAD         = 4'b0001;
    localparam OUTER_LOOP   = 4'b0010;
    localparam INNER_LOOP   = 4'b0011;
    localparam DONE         = 4'b0100;
    
    counter #(.WIDTH(4)) dense_idx_counter_unit (
        .clk(clk),
        .rstn(rstn),
        .load(load_dense_idx_counter),
        .en(en_dense_idx_counter),      // counting when high
        .count_to(4'b1111),
        .count_out(j),
        .done(done_dense_idx_counter)
    );
    
    counter #(.WIDTH(4)) sparse_idx_counter_unit (
        .clk(clk),
        .rstn(rstn),
        .load(load_sparse_idx_counter),
        .en(en_sparse_idx_counter),      // counting when high
        .count_to(4'b0010),  // Counts 0,1,2 (3 sparse indices), we set 3, if we set 2 then it will done as soon as after reach 2
        .count_out(i),
        .done(done_sparse_idx_counter)
    );
    
    // Combinational logic
    always @(*) begin
        dense_ld = 0;
        sparse_ld = 0;
        en_sparse_idx_counter = 0;
        en_dense_idx_counter = 0;
        load_sparse_idx_counter = 0;
        load_dense_idx_counter = 0;
        next_state = state;
        dense_done = 0;
        
        case (state)
            IDLE: begin
                if (start)
                    next_state = LOAD;
                else
                    next_state = IDLE;
            end
            
            LOAD: begin
                dense_ld = 1;
                sparse_ld = 1;
                load_sparse_idx_counter = 1;
                load_dense_idx_counter = 1;
                next_state = OUTER_LOOP;
            end
            
            OUTER_LOOP: begin
                en_dense_idx_counter = 1;
                next_state = INNER_LOOP;
                
            end
            
            INNER_LOOP: begin
                if (done_dense_idx_counter) begin
                    if (done_sparse_idx_counter) begin
                        load_sparse_idx_counter = 1;
                        load_dense_idx_counter = 1;
                        dense_done = 1;
                        next_state = DONE;
                    end else begin
                        en_dense_idx_counter = 0;
                        en_sparse_idx_counter = 1;
                        load_dense_idx_counter = 1;
                        dense_done = 1;
                        next_state = OUTER_LOOP;
                    end
                end else begin
                    en_dense_idx_counter = 1;
                    next_state = INNER_LOOP;
                end
            end
            
            DONE: begin
                next_state = IDLE;
            end
            
            default: next_state = IDLE;
        endcase
    end
    
    // Sequential logic
    always @(posedge clk or negedge rstn) begin
        if (!rstn) begin
            state <= IDLE;
        end else begin
            state <= next_state;
        end
    end
    
    assign done = (state == DONE);

endmodule
