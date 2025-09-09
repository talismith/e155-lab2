// Tali Smith, natasmith@hmc.edu, 9/6/2025
// This module takes in the clock and all 8 switches, and toggles between 
// selecting the first 4 and last 4 switches every clock cycle
module selectSwitches(input  logic       clk,
                      input  logic       leftDisplayEn,
                      input  logic [7:0] s,
                      output logic [3:0] selectedSwitches);
always_ff @(posedge clk)
    if (leftDisplayEn) selectedSwitches <= s[7:4];
    else selectedSwitches <= s[3:0];
endmodule