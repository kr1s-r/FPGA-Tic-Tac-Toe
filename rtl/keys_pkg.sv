`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 12/19/2026 09:54:11 PM
// Design Name: 
// Module Name: keys_pkg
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


package keys_pkg;
    // Key encoding
    typedef enum logic [2:0] {
        KEY_NULL = 3'b000,
        KEY_UP = 3'b001,
        KEY_DOWN = 3'b010,
        KEY_RIGHT = 3'b011,
        KEY_LEFT = 3'b100,
        KEY_ENTER = 3'b101
    } key_t;
endpackage
