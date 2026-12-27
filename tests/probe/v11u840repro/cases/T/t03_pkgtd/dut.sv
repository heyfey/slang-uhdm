package p;
  typedef logic [4:0] t_t;
endpackage
module top (input logic [7:0] b);
  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:0] v;
    always_comb v = $bits(p::t_t)'(b);
  end
endmodule
