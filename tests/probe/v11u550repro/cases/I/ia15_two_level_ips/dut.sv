// v11u550 I/ia15_two_level_ips
module dut(input logic clk, input logic [7:0] s, input logic [7:0] d, output logic [7:0] mem [4][4]);
  always_ff @(posedge clk) mem[s[0 +: 2]][s[2 +: 2]][s[4 +: 2]*2 +: 2] <= d[1:0];
endmodule
