package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module ch(input logic [$bits(pk::alias_t)-1:0] d, output logic q);
  import pk::*;
  logic [$bits(pk::valias_t)-1:0] t;
  assign t = d[4:0];
  assign q = t[0];
endmodule
module top(input logic [6:0] d, output logic a, output logic b);
  ch c1 (.d(d), .q(a));
  ch c2 (.d(~d), .q(b));
endmodule
