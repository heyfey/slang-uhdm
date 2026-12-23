package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
  s_t [N-1:0] acc;
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::acc;
endmodule
