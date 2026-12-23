package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module side(input logic a, output logic b);
  import pk::*;
  assign b = a;
endmodule
module top(input logic [6:0] d, output logic [6:0] q);
  pk::alias_t v;
  assign v = d;
  assign q = v;
  logic sa, sb;
  side u_side(.a(sa), .b(sb));
endmodule
