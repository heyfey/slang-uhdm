package p;
  parameter int W = 4;
  typedef logic [W-1:0] t;
  parameter t On = 4'b0101;
endpackage
module top import p::*; (input logic [3:0] a, output logic o);
  function automatic logic f(logic [3:0] x);
    return x == On;
  endfunction
  assign o = f(a);
endmodule
