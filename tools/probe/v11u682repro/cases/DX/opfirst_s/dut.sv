module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  localparam int L = D + 1;
  assign #(D + 1, 2) wa = $bits(8'h1);
endmodule
module top(input logic [7:0] x, output wire [7:0] a);
  c u1(x, a);
endmodule
