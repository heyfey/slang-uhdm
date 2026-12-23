module c #(parameter int D = 1) (input logic [7:0] x, output wire [7:0] wa);
  assign #(D + 1) wa = $bits(8'h1);
endmodule
module top(input logic [7:0] x, output wire [7:0] a, b);
  c #(.D(2)) u1(x, a);
  c #(.D(3)) u2(x, b);
endmodule
