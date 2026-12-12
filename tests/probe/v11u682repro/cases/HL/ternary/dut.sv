module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  always_comb o = s[0] ? $bits(8'h1) : $bits(16'h1);
endmodule
