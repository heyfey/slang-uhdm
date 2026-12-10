package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module a(output logic o);
  import pk::*;
  logic [$bits(pk::alias_t)-1:0] y;
  assign o = y[1];
endmodule
module b(output logic o);
  logic [$bits(pk::alias_t)-1:0] y;
  assign o = y[2];
endmodule
module top(output logic p, output logic q);
  a ua (.o(p));
  b ub (.o(q));
endmodule
