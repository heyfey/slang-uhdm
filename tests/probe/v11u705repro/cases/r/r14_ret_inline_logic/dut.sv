package p;
  parameter int N = 2;
  function automatic logic [1:0][N-1:0] f(logic [3:0] x);
    logic [1:0][N-1:0] acc;
    acc = x;
    return acc;
  endfunction
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
