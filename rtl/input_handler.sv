`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/19/2026 09:57:31 PM
// Design Name: 
// Module Name: input_handler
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

module input_handler(
    input logic clk,
    input logic reset,
    input logic rx_data_valid,
    input logic [7:0] rx_byte,
    output logic key_valid,
    output keys_pkg::key_t key_type
);

    import keys_pkg::*;
    
    // UART is 8-bits
    localparam logic [7:0] BYTE_UP = 8'h41;
    localparam logic [7:0] BYTE_DOWN = 8'h42;
    localparam logic [7:0] BYTE_RIGHT = 8'h43;
    localparam logic [7:0] BYTE_LEFT = 8'h44;
    localparam logic [7:0] BYTE_ENTER = 8'h0d;
    
    
//    localparam logic [2:0] KEY_NULL = 3'b000;
//    localparam logic [2:0] KEY_UP = 3'b001;
//    localparam logic [2:0] KEY_DOWN = 3'b010;
//    localparam logic [2:0] KEY_RIGHT = 3'b011;
//    localparam logic [2:0] KEY_LEFT = 3'b100;
//    localparam logic [2:0] KEY_ENTER = 3'b101;
    
    key_t key_internal;
    
    always_ff @(posedge clk) begin
        if (reset) begin
            key_valid <= 1'b0;
            key_internal <= KEY_NULL;
        end
        
        else if (rx_data_valid) begin
            case (rx_byte)
                BYTE_UP: begin
                    key_valid <= 1'b1;
                    key_internal <= KEY_UP;
                end
                
                BYTE_DOWN: begin
                    key_valid <= 1'b1;
                    key_internal <= KEY_DOWN;
                end
                
                BYTE_RIGHT: begin
                    key_valid <= 1'b1;
                    key_internal <= KEY_RIGHT;
                end
                
                BYTE_LEFT: begin
                    key_valid <= 1'b1;
                    key_internal <= KEY_LEFT;
                end
                
                BYTE_ENTER, 8'h0A: begin
                    key_valid <= 1'b1;
                    key_internal <= KEY_ENTER;
                end
                
                default: begin
                    key_valid <= 1'b0;
                    key_internal <= KEY_NULL;
                end
            endcase
        end
        
        else begin
            key_valid <= 1'b0;
            key_internal <= KEY_NULL;
        end
    end
    
    assign key_type = key_internal;
    
endmodule
