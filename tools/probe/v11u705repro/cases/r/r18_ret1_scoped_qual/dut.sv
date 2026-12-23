package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  import p::*;
  function automatic p::s_t [1:0] f(logic [3:0] x);
    s_t [1:0] acc;
    acc = x;
    return acc;
  endfunction
  assign o = f(i);
endmodule
