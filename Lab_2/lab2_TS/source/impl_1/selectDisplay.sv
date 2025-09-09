// Tali Smith, natasmith@hmc.edu, 9/6/2025
// This module takes in the clock and switches, and outputs display enables that are always opposite of each other, 
// switching between enabling left vs right display every clock cycle, and toggling between the switches that are signaling display
module selectDisplay(input  logic 		int_osc, reset,
					 input  logic [7:0] s,
                     output logic 		leftDisplayEn, rightDisplayEn,
					 output logic [3:0] selectedSwitches);
logic [24:0]counter;

always_ff @(posedge int_osc)
    begin
        if (~reset) begin
			counter <= 0;
			leftDisplayEn <= 1'b0;
		end	else if (counter == 25'd24000 - 1) begin
            counter <= 0;
            leftDisplayEn <= ~leftDisplayEn;
        end else begin
            counter <= counter + 25'd1;
        end
    end
assign rightDisplayEn = ~leftDisplayEn;

always_comb
	if (~leftDisplayEn) selectedSwitches = s[7:4];
		else selectedSwitches = s[3:0];

endmodule
