// Tali Smith, natasmith@hmc.edu, 9/7/2025
// Testbench for E155 lab 2 switchSum module
module testbench_switchSum();
	 logic 		 clk;
	 logic [7:0] s;
	 logic [4:0] led, ledexpected;
	 logic [12:0] vectornum, errors;

    switchSum dut(s, led);

    always
        begin
            clk = 1; #5; clk = 0; #5;
        end

// load vectors, tests
    initial
        begin
            vectornum = 5'd0; errors = 0; #22;
			vectornum = 5'd1; s = 8'b0000_0000; ledexpected = 5'b00000; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd2; s = 8'b0001_0000; ledexpected = 5'b00001; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd3; s = 8'b0001_0001; ledexpected = 5'b00010; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd4; s = 8'b0010_0001; ledexpected = 5'b00011; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd5; s = 8'b0010_0011; ledexpected = 5'b00101; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd6; s = 8'b0100_0100; ledexpected = 5'b01000; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd7; s = 8'b1000_0001; ledexpected = 5'b01001; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd8; s = 8'b1001_1001; ledexpected = 5'b10010; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			vectornum = 5'd9; s = 8'b1111_1111; ledexpected = 5'b11110; #10;
			assert(led === ledexpected) else begin $error ("Error: s = %b,  outputs = %b (%b expected)", s, led, ledexpected);
				errors++;
				end
			$display("%d tests completed with %d errors", vectornum, errors);
			$stop;
		end
	 
endmodule