`timescale 1ns / 1ps

module Item_FSM(
    input N, D, Q, clk, resetn, take,
    output [7:0] dig_sel,
    output [6:0] sseg_out,
    output dp_ctrl, LED_R, LED_G, LED_B,
    output reg r5, r10, r20, waiting
    );
    
    wire n_db, d_db, q_db, take_db;
    wire [11:0] money_inserted_bcd, change_due_bcd;
    reg [7:0] red_led_duty, green_led_duty;
    reg [3:0] current_state, next_state;
    reg [7:0] money_inserted, change_due;
    reg [2:0] change;
    
    
    localparam [3:0] c0 = 4'b0000, c5 = 4'b0001, c10 = 4'b0010, c15 = 4'b0011, c20 = 4'b0100;
    localparam [3:0] c25 = 4'b0101, c30 = 4'b0110, c35 = 4'b0111, c40 = 4'b1000, c45 = 4'b1001;
    
    button nickel_debouncer(
    .clk(clk), 
    .reset_n(resetn), 
    .noisy(N), 
    .p_edge(n_db)
    );
    
    button dime_debouncer( 
    .clk(clk), 
    .reset_n(resetn), 
    .noisy(D), 
    .p_edge(d_db)
    );
    
    button quarter_debouncer( 
    .clk(clk), 
    .reset_n(resetn), 
    .noisy(Q), 
    .p_edge(q_db)
    );
    
    button take_debouncer(
    .clk(clk), 
    .reset_n(resetn), 
    .noisy(take), 
    .p_edge(take_db)
    );
    
    always @(posedge clk or negedge resetn)
    begin
        if (!resetn)
            current_state = c0;
        else
        current_state <= next_state;
    end
    
    always @*
    begin
        next_state = current_state;
        waiting = 1'b0;
        change = 3'b0;
        money_inserted = 8'd0;
        change_due = 8'd0;
        case (current_state)
        c0 :
            begin
                waiting = 1'b0;
                money_inserted = 8'd0;
                change_due = 8'd0;
                if (q_db)
                next_state = c25;
                else if (d_db)
                next_state = c10;
                else if (n_db)
                next_state = c5;
                else
                next_state = current_state;
            end
        c5 :
            begin
                waiting = 1'b0;
                money_inserted = 8'h05;
                change_due = 8'd0;
                if (q_db)
                next_state = c30;
                else if (d_db)
                next_state = c15;
                else if (n_db)
                next_state = c10;
                else
                next_state = current_state;
            end
        c10 :
            begin
                waiting = 1'b0;
                money_inserted = 8'h0a;
                change_due = 8'd0;
                if (q_db)
                next_state = c35;
                else if (d_db)
                next_state = c20;
                else if (n_db)
                next_state = c15;
                else
                next_state = current_state;
            end
        c15 : 
            begin
                waiting = 1'b0;
                money_inserted = 8'd15;
                change_due = 8'd0;
                if (q_db)
                next_state = c40;
                else if (d_db)
                next_state = c25;
                else if (n_db)
                next_state = c20;
                else
                next_state = current_state;
            end
        c20 : 
            begin
                waiting = 1'b0;
                money_inserted = 8'd20;
                change_due = 8'd0;
                if (q_db)
                next_state = c45;
                else if (d_db)
                next_state = c30;
                else if (n_db)
                next_state = c25;
                else
                next_state = current_state;
            end
        c25 : 
            begin
                waiting = 1'b1;
                money_inserted = 8'd25;
                change_due = 8'd0;
                change = 3'b000;
                if (take_db)
                next_state = c0;
                else
                next_state = current_state;
            end
        c30 : 
            begin
                waiting = 1'b1;
                money_inserted = 8'd30;
                change_due = 8'd5;
                change = 3'b001;
                if (take_db)
                next_state = c0;
                else
                next_state = current_state;
            end
        c35 : 
            begin
                waiting = 1'b1;
                money_inserted = 8'd35;
                change_due = 8'd10;
                change = 3'b010;
                if (take_db)
                next_state = c0;
                else
                next_state = current_state;
            end
        c40 : 
            begin
                waiting = 1'b1;
                money_inserted = 8'd40;
                change_due = 8'd15;
                change = 3'b011;
                if (take_db)
                next_state = c0;
                else
                next_state = current_state;
            end
        c45 : 
            begin
                waiting = 1'b1;
                money_inserted = 8'd45;
                change_due = 8'd20;
                change = 3'b100;
                if (take_db)
                next_state = c0;
                else
                next_state = current_state;
            end
        default : next_state = c0;
        endcase
        
        r5 = change[0];
        r10 = change [1];
        r20 = change [2];
        
        if (waiting)
        begin
            green_led_duty = 8'b0000_1111;
            red_led_duty = 8'b0000_0000;
        end    
        else
        begin
            red_led_duty = 8'b0000_1111;
            green_led_duty = 8'b0000_0000;
        end
        
    end
    
    DoubleDabble money_converter(money_inserted, money_inserted_bcd);
    DoubleDabble change_converter(change_due, change_due_bcd);
    
    sseg_driver_m display_driver(
    .clk(clk),
    .reset(resetn),
    .sseg_out(sseg_out),
    .dig_sel(dig_sel),
    .dp_ctrl(dp_ctrl),
    .I0({1'b1, change_due_bcd[7:4], 1'b0}),
    .I1({1'b1, change_due_bcd[3:0], 1'b0}),
    .I2(6'b0_0000_0),
    .I3(6'b0_0000_0),
    .I4(6'b0_0000_0),
    .I5(6'b0_0000_0),
    .I6({1'b1, money_inserted_bcd[7:4], 1'b0}),
    .I7({1'b1, money_inserted_bcd[3:0], 1'b0})
    );
    
    rgb_driver led_driver(
    .clk(clk),
    .reset_n(resetn),
    .red_duty(red_led_duty),
    .green_duty(green_led_duty),
    .blue_duty(8'b0000_0000),
    .red_LED(LED_R),
    .green_LED(LED_G),
    .blue_LED(LED_B)
    );
    
endmodule
