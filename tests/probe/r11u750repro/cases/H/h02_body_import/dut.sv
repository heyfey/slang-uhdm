package pk;
  parameter int N = 4;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
endpackage
module m (input pk::s_t i, output logic [3:0] o);
  import pk::*;
  assign o = {i.a, i.b};
endmodule
module top (input pk::s_t i, output logic [3:0] o);
  m u (.i(i), .o(o));
endmodule
