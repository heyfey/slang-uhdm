package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
endpackage
module top import p::*; (input logic [1:0] i, output logic [3:0] o);
  function automatic logic [3:0] f(logic [1:0] x);
    s_t [N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
  assign o = f(i);
endmodule
