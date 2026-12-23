package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module top(input logic [6:0] d, output logic o);
  import pk::*;
  typedef struct packed { logic [$bits(pk::alias_t)-1:0] f; } s_t;
  s_t y;
  assign y.f = d;
  assign o = y.f[1];
endmodule
