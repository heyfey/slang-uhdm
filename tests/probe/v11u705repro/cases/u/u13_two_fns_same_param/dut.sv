package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
  function automatic logic [3:0] g(logic [3:0] x);
    s_t [N-1:0] loc;
    s_t [N-1:0] loc2;
    loc = f(x);
    loc2 = loc;
    return loc2;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::g(i);
endmodule
