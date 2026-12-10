package p;
  localparam W = 8;
  class c;
    localparam U = (W)'('b??1?_????);
    function logic f(logic [7:0] x); return x == U; endfunction
  endclass
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a == 8'd0;
endmodule
