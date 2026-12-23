// v11u550 I/ia02_minus_colon
module dut(input logic clk, input logic [7:0] s, input logic [7:0] d, output logic [7:0] q [4]);
  always_ff @(posedge clk) q[s[7 -: 2]][3 -: 4] <= d[3:0];
endmodule
