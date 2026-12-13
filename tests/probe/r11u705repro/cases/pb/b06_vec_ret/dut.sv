package p;
  parameter int N = 2;
  function automatic logic [N-1:0] f(logic [1:0] x);
    return x;
  endfunction
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
