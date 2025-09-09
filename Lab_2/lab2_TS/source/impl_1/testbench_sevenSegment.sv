// Tali Smith, natasmith@hmc.edu, 9/6/25
// testbench for Lab 2 seven segment module

module testbench_sevenSegment();
    logic        clk, reset;
    logic [3:0]  s;
    logic [6:0]  seg;
    logic [6:0]  segexpected;
	logic [31:0] vectornum, errors;
	logic [10:0] testvectors[10000:0];

    sevenSegment dut(s, seg);

    always
        begin
            clk = 1; #5; clk = 0; #5;
        end

// load vectors, pulse reset, tests
    initial
        begin
            vectornum = 5'd0; errors = 0; reset = 1'b1; #22; reset = 1'b0;
			vectornum = 5'd1; s = 4'b0000; segexpected = 7'b100_0000; #10;
            vectornum = 5'd2; s = 4'b0001; segexpected = 7'b111_1001; #10;
            vectornum = 5'd3; s = 4'b0010; segexpected = 7'b010_0100; #10;
            vectornum = 5'd4; s = 4'b0011; segexpected = 7'b011_0000; #10;
            vectornum = 5'd5; s = 4'b0100; segexpected = 7'b001_1001; #10;
            vectornum = 5'd6; s = 4'b0101; segexpected = 7'b001_0010; #10;
            vectornum = 5'd7; s = 4'b0110; segexpected = 7'b000_0010; #10;
            vectornum = 5'd8; s = 4'b0111; segexpected = 7'b111_1000; #10;
            vectornum = 5'd9; s = 4'b1000; segexpected = 7'b000_0000; #10;
            vectornum = 5'd10; s = 4'b1001; segexpected = 7'b001_0000; #10;
            vectornum = 5'd11; s = 4'b1010; segexpected = 7'b000_1000; #10;
            vectornum = 5'd12; s = 4'b1011; segexpected = 7'b000_0011; #10;
            vectornum = 5'd13; s = 4'b1100; segexpected = 7'b100_0110; #10;
            vectornum = 5'd14; s = 4'b1101; segexpected = 7'b010_0001; #10;
            vectornum = 5'd15; s = 4'b1110; segexpected = 7'b000_0110; #10;
            vectornum = 5'd16; s = 4'b1111; segexpected = 7'b000_1110; #10;
			vectornum = 5'd17;
        end



// check results on falling edge
    always @(negedge clk)
        if (~reset) begin
            if (seg !== segexpected) begin 
                $display("Error: inputs %b", s);
                $display(" outputs = %b (%b expected)", seg, segexpected);
				$display(" during test %d ", vectornum);
                errors = errors + 1;
            end
			else $display("it worked!");
            vectornum = vectornum + 1;
            if (vectornum === 5'd17) begin
                $display("%d tests completed with %d errors", vectornum, errors);
                $stop;
            end
        end

endmodule