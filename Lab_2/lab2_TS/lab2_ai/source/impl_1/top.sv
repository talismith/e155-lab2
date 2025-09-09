module timeMultiplex7Seg(
    input logic clk,         // Clock input
    input logic [3:0] s1,    // First 4-bit input (for first display)
    input logic [3:0] s2,    // Second 4-bit input (for second display)
    output logic [6:0] seg1, // Seven-segment output for the first display
    output logic [6:0] seg2  // Seven-segment output for the second display
);

    // Internal signal for the multiplexing
    logic mux_select; // Control the multiplexing between displays

    // Instantiate the 7-segment decoder for the first display
    determineHex hex_decoder1 (
        .clk(clk),
        .s(s1),
        .seg(seg1)
    );

    // Instantiate the 7-segment decoder for the second display
    determineHex hex_decoder2 (
        .clk(clk),
        .s(s2),
        .seg(seg2)
    );

    // Counter for multiplexing (use a slower clock to multiplex displays)
    logic [15:0] counter; // 16-bit counter for multiplexing

    always_ff @(posedge clk) begin
        // Increment the counter every clock cycle
        counter <= counter + 1;

        // Toggle multiplex select every 2^16 clock cycles (this creates a visible multiplex)
        if (counter == 16'hFFFF) begin
            mux_select <= ~mux_select;
            counter <= 16'b0; // Reset the counter after a full cycle
        end
    end

    // Control which display is active based on multiplexing
    always_comb begin
        if (mux_select) begin
            seg1 = 7'b1111111; // Turn off first display
            seg2 = seg2;       // Display second input on second display
        end else begin
            seg1 = seg1;       // Display first input on first display
            seg2 = 7'b1111111; // Turn off second display
        end
    end

endmodule

// Seven segment decoder (same as provided, unchanged)
module determineHex(input logic clk, input logic [3:0] s, output logic [6:0] seg);

always_comb
    case (s)
        4'b0000: seg = 7'b1000000; // 0
        4'b0001: seg = 7'b1111001; // 1
        4'b0010: seg = 7'b0100100; // 2
        4'b0011: seg = 7'b0110000; // 3
        4'b0100: seg = 7'b0011001; // 4
        4'b0101: seg = 7'b0010010; // 5
        4'b0110: seg = 7'b0000010; // 6
        4'b0111: seg = 7'b1111000; // 7
        4'b1000: seg = 7'b0000000; // 8
        4'b1001: seg = 7'b0010000; // 9
        4'b1010: seg = 7'b0001000; // A
        4'b1011: seg = 7'b0000011; // b
        4'b1100: seg = 7'b1000110; // C
        4'b1101: seg = 7'b0100001; // d
        4'b1110: seg = 7'b0000110; // E
        4'b1111: seg = 7'b0001110; // F
        default: seg = 7'b1111111; // off
    endcase
endmodule
