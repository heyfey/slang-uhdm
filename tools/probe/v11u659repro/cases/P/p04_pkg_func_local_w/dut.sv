package p;
  localparam W = 8;
  function automatic logic f(logic [7:0] x);
    localparam U = (W)'('b??1?_????);
    return x == U;
  endfunction
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = f(a);
endmodule
