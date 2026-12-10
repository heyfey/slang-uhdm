package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module top(output logic o);
  import pk::*;
  for (genvar i = 0; i < 3; i++) begin : g
    logic [$bits(pk::alias_t)-'d1:'h0] v;
  end
  assign o = g[1].v[0];
endmodule
