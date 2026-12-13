package p;
  parameter int N = 2;
  function automatic logic [3:0] f(logic [1:0] x);
    logic [N-1:0] acc;
    acc = x;
    return {2'b0, acc};
  endfunction
endpackage
module top(input logic [1:0] i, output logic [3:0] o);
  assign o = p::f(i);
endmodule
