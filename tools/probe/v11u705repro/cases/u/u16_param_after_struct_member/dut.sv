package p;
  parameter int N = 2;
  typedef struct packed { logic [N-1:0] a; logic b; } s_t;
  function automatic logic [5:0] f(logic [5:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module top (input logic [5:0] i, output logic [5:0] o);
  assign o = p::f(i);
endmodule
