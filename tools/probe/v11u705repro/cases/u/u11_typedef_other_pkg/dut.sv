package a;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
package p;
  parameter int N = 2;
  function automatic logic [3:0] f(logic [3:0] x);
    a::s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
