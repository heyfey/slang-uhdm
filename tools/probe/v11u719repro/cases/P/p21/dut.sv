package q;
  parameter int W = 4;
  typedef logic [7:0] byte8;
  typedef logic signed [5:0] s6;
  typedef logic one;
  typedef logic [1:0][3:0] pa2;
  typedef byte8 b8alias;
  typedef logic [W-1:0] wv;
endpackage
module child #(parameter int N = 2) (input q::byte8 [N-1:0] i1);
endmodule
module top (input logic [15:0] x);
  child c0 (.i1(x));
endmodule
