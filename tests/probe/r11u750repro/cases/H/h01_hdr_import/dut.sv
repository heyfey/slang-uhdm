package pk;
  parameter int N = 4;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
endpackage
module m
  import pk::*;
(input s_t i, output logic [N-1:0] o);
  assign o = {i.a, i.b};
endmodule
module top (input pk::s_t i, output logic [3:0] o);
  m u (.i(i), .o(o));
endmodule
