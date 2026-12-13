package p;
  parameter int N = 2;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
  function automatic e_t [1:0][N-1:0] f(logic [3:0] x);
    e_t [1:0][N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [7:0] o);
  assign o = p::f(i);
endmodule
