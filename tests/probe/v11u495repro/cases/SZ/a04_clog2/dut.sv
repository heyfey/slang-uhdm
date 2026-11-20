module a04_sub #(parameter int W = 16) ();
  logic [7:0] a [$clog2(W)];
  logic [7:0] b [$clog2(W)+1];
  wire  [7:0] c [$clog2(W)];
  logic [7:0] d [$bits(a)];
endmodule
module a04_clog2 ();
  a04_sub u0 ();
  a04_sub #(.W(64)) u1 ();
endmodule
