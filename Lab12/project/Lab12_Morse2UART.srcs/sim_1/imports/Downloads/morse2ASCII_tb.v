`timescale 1ns / 1ps

module morse2ASCII_tb;
    localparam integer CLOCK_HALF_PERIOD_NS = 5;
    localparam integer MORSE_UNIT_NS = 150_000_000;

    reg clk;
    reg resetn;
    reg button;
    wire usb_TX;
    wire uart_write;

    morse2ASCII dut (
        .clk(clk),
        .resetn(resetn),
        .button(button),
        .usb_TX(usb_TX)
    );

    // Observe the write request in whichever version of the top is being tested.
    assign uart_write = dut.transmitter.wr_uart;

    always #CLOCK_HALF_PERIOD_NS clk = ~clk;

    initial begin
        $timeformat(-3, 6, " ms", 0);
        clk = 1'b0;
        resetn = 1'b0;
        button = 1'b0;
        repeat (10) @(negedge clk);
        resetn = 1'b1;
        @(negedge clk);

        $display("Sending i (two dots), then e (one dot).");
        button = 1'b1;
        #MORSE_UNIT_NS;
        button = 1'b0;
        #MORSE_UNIT_NS;
        button = 1'b1;
        #MORSE_UNIT_NS;
        button = 1'b0;

        // Start the next letter halfway through gap count 3 (525 ms).
        // The decoder enters L_gap only on a new press during that count.
        #(3 * MORSE_UNIT_NS + MORSE_UNIT_NS / 2);
        button = 1'b1;
        #MORSE_UNIT_NS;
        button = 1'b0;

        // W_gap occurs at count 5. Leave time for the UART to finish.
        #(6 * MORSE_UNIT_NS);
        $display("%0t stimulus complete.", $realtime);
        $finish;
    end

    always @(dut.symbol_count) begin
        if (resetn)
            $strobe("%0t symbol_count=%0d symbol=%05b addr=%02h",
                    $realtime, dut.symbol_count, dut.symbol, dut.bROM_address);
    end

    always @(dut.button2morse.gap_counter_current) begin
        if (resetn)
            $strobe("%0t gap_count=%0d", $realtime,
                    dut.button2morse.gap_counter_current);
    end

    always @(posedge dut.letter_gap or posedge dut.word_gap or
             posedge dut.word_gap_delayed) begin
        if (resetn)
            $strobe("%0t letter_gap=%b word_gap=%b word_gap_delayed=%b",
                    $realtime, dut.letter_gap, dut.word_gap, dut.word_gap_delayed);
    end

    always @(posedge clk) begin
        if (resetn && uart_write)
            $display("%0t UART write request data=%02h addr_now=%02h full=%b letter_gap=%b word_gap=%b word_gap_delayed=%b",
                     $realtime, dut.bROM_data, dut.bROM_address, dut.full, dut.letter_gap,
                     dut.word_gap, dut.word_gap_delayed);
    end
endmodule
