package p;
  parameter int N = 2;
  typedef enum logic [1:0] {A, B, C} e_t;
  function automatic logic [3:0] f(logic [1:0] x);
    e_t [N-1:0] acc;
    acc = {x, x};
    return acc;
  endfunction
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
