package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  typedef s_t [N-1:0] a_t;
  function automatic a_t f(logic [3:0] x);
    a_t acc;
    acc = x;
    return acc;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
