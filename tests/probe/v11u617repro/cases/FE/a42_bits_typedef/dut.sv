module top #(parameter int W = 5) (input logic [W-1:0] a, output logic z);
  typedef logic [W-1:0] w_t;
  logic [$bits(w_t)-1:0] v;
  assign v = a;
  always_comb begin z = 0; foreach (v[k]) z ^= v[k]; end
endmodule
