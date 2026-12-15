package pk;
  parameter int N = 4;
  typedef struct packed { logic a; logic [2:0] b; } s_t;
endpackage
module m
  import pk::*;
(input logic [3:0] i, output logic [3:0] o);
  assign o = i + N;
endmodule
module top (input logic [3:0] i, output logic [3:0] o);
  m u (.i(i), .o(o));
endmodule
