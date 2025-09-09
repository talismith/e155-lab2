// Tali Smith, natasmith@hmc.edu, 9/7/2025
// Testbench for E155 lab 2 top module
module testbench_top();
	logic       clk, reset;
    logic [7:0] s;
    logic [6:0] seg, segexpected;
    logic       leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected;
    logic [4:0] led, ledexpected;
	logic [31:0] vectornum, errors;
	
    top dut(clk, reset, s, seg, leftDisplayEn, rightDisplayEn, led);

    always
        begin
            clk = 1; #5; clk = 0; #5;
        end

	initial
		begin
		    vectornum = 5'd0; errors = 0; reset = 1'b1; #22; reset = 1'b0;
			vectornum = 5'd1; s = 8'b00001111; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1; 
			segexpected = 7'b1000000; ledexpected = 5'b01111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd2; s = 8'b00001111; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; 
			segexpected = 7'b0001110; ledexpected = 5'b01111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd3; s = 8'b11110000; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1;
			segexpected = 7'b0001110; ledexpected = 5'b01111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd4; s = 8'b11110000; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; 
			segexpected = 7'b1000000; ledexpected = 5'b01111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd5; s = 8'b10010110; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1;
			segexpected = 7'b0010000; ledexpected = 5'b01111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd6; s = 8'b10010110; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0;
			segexpected = 7'b0000010; ledexpected = 5'b01111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd7; s = 8'b10100001; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1;
			segexpected = 7'b0001000; ledexpected = 5'b01011; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd8; s = 8'b10100001; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; 
			segexpected = 7'b1111001; ledexpected = 5'b01011; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected)) else begin
				$error("Error: s: %b,  output seg = %b (%b expected)", s, seg, segexpected);
				$display("led: %b (%b expected)", led, ledexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			$display("%d tests completed with %d errors", vectornum, errors);
			$stop;
		end
		
endmodule