module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  wire [7:0] #D n = $bits(8'h1);
  assign wa = n;
endmodule
module top(input logic [7:0] x, output wire [7:0] a, b);
  c u1(x, a);
  c u2(x, b);
endmodule
