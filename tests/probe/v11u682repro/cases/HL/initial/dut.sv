module top(input logic clk, input logic [7:0] i, input logic [1:0] s, output logic [7:0] o);
  initial o = $bits(8'h1);
endmodule
