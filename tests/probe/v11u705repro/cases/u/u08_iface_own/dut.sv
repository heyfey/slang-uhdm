package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
interface ifc;
  import p::*;
  logic [3:0] d;
  function automatic logic [3:0] g(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endinterface
module top (input logic [3:0] i, output logic [3:0] o);
  ifc u ();
  assign u.d = i;
  assign o = u.g(u.d);
endmodule
