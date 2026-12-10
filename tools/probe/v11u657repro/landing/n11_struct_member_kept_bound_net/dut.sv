package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  typedef struct packed { logic [$bits(pk::alias_t)-1:0] f; logic g; } s_t;
  wire s_t s = {d, 1'b0};
  s_t v;
  assign v = s;
  assign o = v.f[0] ^ v.g;
endmodule
