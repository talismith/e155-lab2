// Tali Smith, natasmith@hmc.edu, 9/6/2025
// Lab 2
// This module adds the values of the two hex numbers represented by s[7:4] + s[3:0]
// and represents that sum in binary using 5 leds
module switchSum(input  logic [7:0] s,
				 output logic [4:0] led);

	assign led = s[7:4] + s[3:0];
endmodule 