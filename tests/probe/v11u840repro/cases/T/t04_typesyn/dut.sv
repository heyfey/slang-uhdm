module top (input logic [7:0] b);
  typedef logic [4:0] t_t;
  for (genvar i = 0; i < 2; i++) begin : g
    logic [7:0] v;
    always_comb v = $bits(logic [4:0])'(b);
  end
endmodule
