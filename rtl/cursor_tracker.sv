//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 04/07/2026 01:29:02 PM
// Design Name: 
// Module Name: cursor_tracker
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

// Tracks cursor position
module cursor_tracker(
    input logic clk,
    input logic reset,
    input logic key_valid,            // gives signal that key was pressed
    input keys_pkg::key_t key_type,
    output logic [3:0] cell_address,  // 0-8 current cursor position
    output logic move_valid           // 1-cycle pulse on pressing ENTER
);

    import keys_pkg::*;
    
//    localparam KEY_NULL = 3'd0, 
//               KEY_UP = 3'd1,
//               KEY_DOWN = 3'd2,
//               KEY_RIGHT = 3'd3,
//               KEY_LEFT = 3'd4,
//               KEY_ENTER = 3'd5;
    
    // Internal Signals
    logic [1:0] cursor_row, cursor_col; // finds what row and column the cursor on grid is on
    
    // Cell Address is the following on the board:
    // cell-address:  0  |   1  |   2  |   
    //                3  |   4  |   5  |  
    //                6  |   7  |   8
    assign cell_address = (cursor_row * 3) + cursor_col; // row*3 + col
    assign move_valid = key_valid && (key_type == KEY_ENTER);
    
    // Check cursor position based on arrow keys
    always_ff @(posedge clk) begin
        if (reset) begin
            cursor_col <= 2'b00;
            cursor_row <= 2'b00;
        end
        
        // makes sure row and cols don't go out of bounds
        else if (key_valid) begin
            case(key_type)
                KEY_UP: begin
                    if (cursor_row > 0) cursor_row <= cursor_row - 1;
                end
                
                KEY_DOWN: begin
                    if (cursor_row < 2) cursor_row <= cursor_row + 1;
                end
                
                KEY_LEFT: begin
                    if (cursor_col > 0) cursor_col <= cursor_col - 1;
                end
                
                KEY_RIGHT: begin
                    if (cursor_col < 2) cursor_col <= cursor_col + 1;
                end
                
                default: ;
            endcase
        end
    end

endmodule
