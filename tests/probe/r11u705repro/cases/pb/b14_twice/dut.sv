package p;
  parameter int N = 2;
  typedef struct packed {logic a; logic b;} s_t;
  function automatic logic [3:0] f(logic [1:0] x);
    s_t [N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
endpackage
module m(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
module top(input logic [1:0] i, output logic [3:0] o, output logic [3:0] o2);
  m u1(.i(i), .o(o));
  m u2(.i(i), .o(o2));
endmodule
