package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module top #(parameter int N = 4) (input logic [3:0] i, output logic [3:0] o);
  import p::s_t;
  function automatic logic [3:0] g(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = {x, x};
    return 4'(loc);
  endfunction
  assign o = p::f(i) ^ g(i);
endmodule
