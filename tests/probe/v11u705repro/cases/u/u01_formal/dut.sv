package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(s_t [N-1:0] x);
    return x;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
