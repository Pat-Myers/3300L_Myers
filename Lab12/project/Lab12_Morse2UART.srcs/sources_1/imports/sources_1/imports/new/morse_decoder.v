`timescale 1ns / 1ps

module morse_decoder(
    input clk, resetn, B,
    output [7:0] dig_sel,
    output [6:0] sseg_out,
    output dp_ctrl, word_done, letter_done, w_done_delayed,
    output [4:0] symbol_out, 
    output [2:0] symbol_count_out
    );
    
    localparam [2:0] IDLE = 3'b000, B_push = 3'b001, dot_detect = 3'b010, dash_detect = 3'b011, B_up = 3'b100, L_gap = 3'b101, W_gap = 3'b110; 
    
    wire pos_edge, neg_edge;
    reg [2:0] symbol_count;
    wire [3:0] press_counter_current, gap_counter_current;
    reg [4:0] symbol;
    
    reg [5:0] display_conversion5, display_conversion4, display_conversion3, display_conversion2, display_conversion1;
    reg press_counter_restart, gap_counter_restart;
    reg [2:0] current_state, next_state;
    reg dot, dash, letter, word, Q5_check;
    
    reg press_timer_enable, gap_timer_enable;
    wire press_counter_enable, gap_counter_enable;
    
    button button_debounce_edge(
    .clk(clk),
    .reset_n(resetn),
    .noisy(B),
    .p_edge(pos_edge),
    .n_edge(neg_edge)
    );
    
    timer_parameter #(.FINAL_VALUE(14999999)) press_timer(
    .clk(clk),
    .reset_n(resetn),
    .enable(press_timer_enable),
    .clear(current_state != B_push),
    .done(press_counter_enable)
    );
    
    udl_counter press_counter(
    .clk(clk),
    .reset_n(resetn),
    .enable(press_counter_enable | press_counter_restart),
    .up(1'b1),
    .load(press_counter_restart),
    .D(4'd0),
    .Q(press_counter_current)
    );
    
    timer_parameter #(.FINAL_VALUE(14999999)) gap_timer(
    .clk(clk),
    .reset_n(resetn),
    .enable(gap_timer_enable),
    .clear(current_state != B_up),
    .done(gap_counter_enable)
    );
    
    udl_counter gap_counter(
    .clk(clk),
    .reset_n(resetn),
    .enable(gap_counter_enable | gap_counter_restart),
    .up(1'b1),
    .load(gap_counter_restart),
    .D(4'd0),
    .Q(gap_counter_current)
    );
    
    always @(posedge clk or negedge resetn)
    begin
        if (!resetn)
        current_state = IDLE;
        else
        current_state <= next_state;
    end
    
    always @*
    begin
    next_state = current_state;
    dot = 1'b0;
    dash = 1'b0;
    letter = 1'b0;
    word = 1'b0;
    
    press_timer_enable = 1'b0;
    gap_timer_enable = 1'b0;
    press_counter_restart = (current_state != B_push);
    gap_counter_restart = (current_state != B_up);
  
    case (current_state)
        IDLE : begin
                    if (pos_edge)
                        next_state = B_push;
                    else
                        next_state = IDLE; 
               end
        B_push : begin
                    press_timer_enable = 1'b1;
                    if (neg_edge)
                        next_state = dot_detect;
                    else if (press_counter_current >= 4'd3)
                        next_state = dash_detect;
                    else
                        next_state = B_push;
                 end
        dot_detect : begin
                        dot = 1'b1;
                        next_state = B_up;
                     end
        dash_detect : begin
                        dash = 1'b1;
                        next_state = B_up;
                      end
        B_up : begin
                    gap_timer_enable = 1'b1;
                    if (pos_edge && gap_counter_current < 4'd3)
                        next_state = B_push;
                    else if (gap_counter_current == 4'd3 && pos_edge)
                        next_state = L_gap;
                    else if (gap_counter_current >= 4'd5)
                        next_state = W_gap;
                    else
                        next_state = B_up;
                end
        L_gap : begin
                    letter = 1'b1;
                    next_state = B_push;
                end
        W_gap : begin
                    word = 1'b1;
                    next_state = IDLE;
                end
        default : next_state = IDLE;
    endcase
    
  /*  if (symbol_count == 3'd5)
        Q5_check = 1'b1;
    else
        Q5_check = 1'b0;
  */  
    display_conversion5 = symbol[4] ? 6'b1_0001_0 : 6'b1_0000_0;
    display_conversion4 = symbol[3] ? 6'b1_0001_0 : 6'b1_0000_0;
    display_conversion3 = symbol[2] ? 6'b1_0001_0 : 6'b1_0000_0;
    display_conversion2 = symbol[1] ? 6'b1_0001_0 : 6'b1_0000_0;
    display_conversion1 = symbol[0] ? 6'b1_0001_0 : 6'b1_0000_0;
    end
    
    
    always @(posedge clk or negedge resetn) begin
    if (!resetn) begin
        symbol       <= 5'd0;
        symbol_count <= 3'd0;
    end else if (word || letter) begin
        symbol       <= 5'd0;
        symbol_count <= 3'd0;
    end else if (dot ^ dash) begin
        symbol <= {symbol[3:0], dash};
        if (symbol_count == 3'd5)
            symbol_count <= 3'd0;
        else
            symbol_count <= symbol_count + 3'd1;
    end
end
    /*shift_reg5b shift_register5b(
    .clk(clk),
    .resetn(resetn & ~(word|letter)),
    .SI(dash),
    .shift(dot ^ dash),
    .Q(symbol)
    );
    
    udl_counter #(.BITS(3)) segment_counter(
    .clk(clk),
    .reset_n(resetn & ~(word|letter)),
    .enable(dot ^ dash),
    .up(1'b1),
    .load(Q5_check),
    .D(3'd0),
    .Q(symbol_count)
    );
    */
    sseg_driver_m display_driver(
    .clk(clk),
    .reset(resetn),
    .dp_ctrl(dp_ctrl),
    .sseg_out(sseg_out),
    .dig_sel(dig_sel),
    .I0({2'b10, (symbol_count), 1'b0}),
    .I1(6'b0_0000_0),
    .I2(6'b0_0000_0),
    .I3(display_conversion5),
    .I4(display_conversion4),
    .I5(display_conversion3),
    .I6(display_conversion2),
    .I7(display_conversion1)
    );
    
    dFF word_gap_delay(
    .clk(clk),
    .resetn(resetn),
    .D(word),
    .Q(w_done_delayed)
    );
    
    assign word_done = word;
    assign letter_done = letter;
    assign symbol_out = symbol;
    assign symbol_count_out = symbol_count;
    
endmodule
