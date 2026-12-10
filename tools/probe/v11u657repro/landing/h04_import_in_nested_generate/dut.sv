package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module top(output logic o);
  if (1) begin : outer
    import pk::*;
    for (genvar i = 0; i < 2; i++) begin : g
      logic [$bits(pk::alias_t)-1:0] v;
    end
  end
  logic [$bits(pk::alias_t)-1:0] w;
  assign o = w[0] ^ outer.g[0].v[1];
endmodule
