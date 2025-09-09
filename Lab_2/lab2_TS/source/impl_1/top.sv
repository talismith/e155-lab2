// Tali Smith, natasmith@hmc.edu, 9/3/25
// Lab 2
// This code is for MicroPs Lab 2, top module. 
// This module takes in 8 switches and represents the value as two hex numbers on a display
// Additionally, 5 LEDs are used to show the sum of the two hex values
module top(input  logic       reset,
           input  logic [7:0] s,
           output logic [6:0] seg,
           output logic       leftDisplayEn, rightDisplayEn,
           output logic [4:0] led);

logic [3:0]selectedSwitches;

HSOSC hf_osc (.CLKHFPU(1'b1), .CLKHFEN(1'b1), .CLKHF(int_osc));

selectDisplay selectDisplay(int_osc, reset, s, leftDisplayEn, rightDisplayEn, selectedSwitches);
switchSum switchSum(s, led);
sevenSegment sevenSegment(selectedSwitches, seg);

endmodule