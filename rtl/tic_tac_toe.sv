// Tic Tac Toe Game File
module tic_tac_toe(
    input logic clk,
    input logic reset,
    
    input logic key_valid,
    input keys_pkg::key_t key_type,
    input logic [9:0] h_count,
    input logic [9:0] v_count,
    output logic [3:0] red,
    output logic [3:0] green,
    output logic [3:0] blue
);
    
    // Internal Signals
    logic move_valid;
    logic cell_empty;
    logic p1_win, p2_win, draw;
    logic game_over;
    logic ram_we;
    logic [1:0] ram_wd;
    logic [1:0] ram_rd;  
    
    logic [17:0] board;          // 9 cells x 2 bits each (00=empty, 01=P1, 10=P2)
    logic [1:0] game_state;      // default game state to play state
    logic [3:0] cell_address;
    logic player_turn;          
    
    // Track cursor position
    cursor_tracker CURSOR (
        .clk(clk),
        .reset(reset),
        .key_valid(key_valid),
        .key_type(key_type),
        .cell_address(cell_address),
        .move_valid(move_valid)
    );
    
    // Store board state
    ram RAM (
        .clk(clk),
        .reset(reset),
        .write_enable(ram_we),
        .addr(cell_address),
        .write_data(ram_wd),
        .read_data(ram_rd),
        .board(board)
    );
    
    // win detection - purely combinational
    win_check WIN_CHECK (
        .board(board),
        .p1_win(p1_win),
        .p2_win(p2_win),
        .draw(draw)
    );
    
    assign cell_empty = (ram_rd == 2'b00); // check RAM to see if cell is free
    
    // Game FSM
    tic_tac_toe_fsm GAME_FSM (
        .clk(clk),
        .reset(reset),
        .move_valid(move_valid),
        .cell_empty(cell_empty),
        .p1_win(p1_win),
        .p2_win(p2_win),
        .draw(draw),
        .player_turn(player_turn),
        .ram_we(ram_we),        // FSM controls when RAM is written
        .ram_din(ram_wd),       // FSM drives data to RAM
        .game_state(game_state),
        .game_over(game_over)
    );
    
    // Display Controller - drawing logic
    // Renderer: board state + pixel position -> color
    tic_tac_toe_display_controller RENDER (
        .h_count(h_count),
        .v_count(v_count),
        .board(board),
        .cell_address(cell_address),
        .game_state(game_state),
        .player_turn(player_turn),
        .red_vga(red),
        .green_vga(green),
        .blue_vga(blue)
    );
    
endmodule
