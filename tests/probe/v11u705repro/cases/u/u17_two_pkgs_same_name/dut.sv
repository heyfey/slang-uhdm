package a;
  parameter int N = 3;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [5:0] f(logic [5:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  function automatic logic [3:0] f(logic [3:0] x);
    s_t [N-1:0] loc;
    loc = x;
    return loc;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o, output logic [5:0] w);
  assign o = p::f(i);
  assign w = a::f({i, i[1:0]});
endmodule
