package p;
  parameter int M = 1;
  parameter int N = M + 1;
  typedef struct packed {logic a; logic b;} s_t;
  function automatic logic [3:0] f(logic [1:0] x);
    s_t [N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
