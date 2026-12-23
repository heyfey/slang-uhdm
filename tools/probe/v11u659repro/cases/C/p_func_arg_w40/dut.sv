package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = 40'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  function automatic logic f(logic [7:0] x);
    return x == 8'd0;
  endfunction
  assign y = f(U);
endmodule
