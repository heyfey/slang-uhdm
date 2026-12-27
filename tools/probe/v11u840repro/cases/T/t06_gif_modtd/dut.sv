module top (input logic [7:0] b);
  typedef logic [4:0] t_t;
  if (1) begin : g
    logic [7:0] v;
    always_comb v = $bits(t_t)'(b);
  end
endmodule
