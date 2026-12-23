package a;
  parameter int N = 2;
endpackage
package p;
  import a::N;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
