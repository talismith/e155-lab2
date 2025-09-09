// Tali Smith, natasmith@hmc.edu, 9/7/2025
// Testbench for E155 lab 2 selectDisplay module
module testbench_selectDisplay();
	logic 		clk, reset;
	logic [7:0] s;
    logic 		leftDisplayEn, rightDisplayEn;
	logic    	leftDisplayEnexpected, rightDisplayEnexpected;
	logic [3:0] selectedSwitches, selectedSwitchesexpected;
	logic [31:0] vectornum, errors;
	
	selectDisplay dut(clk, reset, s, leftDisplayEn, rightDisplayEn, selectedSwitches);
	
    always
        begin
            clk = 1; #5; clk = 0; #5;
        end
		
    initial
        begin
            vectornum = 5'd0; errors = 0; reset = 1'b1; #22; reset = 1'b0;
			vectornum = 5'd1; s = 8'b00001111; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1; selectedSwitchesexpected = 4'b0000; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd2; s = 8'b00001111; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; selectedSwitchesexpected = 4'b1111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd3; s = 8'b11110000; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1; selectedSwitchesexpected = 4'b1111; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd4; s = 8'b11110000; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; selectedSwitchesexpected = 4'b0000; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd5; s = 8'b10010110; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1; selectedSwitchesexpected = 4'b1001; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd6; s = 8'b10010110; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; selectedSwitchesexpected = 4'b0110; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd7; s = 8'b10100001; leftDisplayEnexpected = 1'b0; rightDisplayEnexpected = 1'b1; selectedSwitchesexpected = 4'b1010; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
			vectornum = 5'd8; s = 8'b10100001; leftDisplayEnexpected = 1'b1; rightDisplayEnexpected = 1'b0; selectedSwitchesexpected = 4'b0001; #2000000;
			assert((leftDisplayEn === leftDisplayEnexpected) & (rightDisplayEn === rightDisplayEnexpected) & (selectedSwitches === selectedSwitchesexpected)) else begin
				$error("Error: s: %b,  output switches = %b (%b expected)", s, selectedSwitches, selectedSwitchesexpected);
				$display("enables: %b %b (%b %b expected)", leftDisplayEn, rightDisplayEn, leftDisplayEnexpected, rightDisplayEnexpected); 
				errors++;
				end
			#2000000;
 
		end
endmodule