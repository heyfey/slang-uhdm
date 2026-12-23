module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  assign o = $bits(8'h1) + 1;
endmodule
