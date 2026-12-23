package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  function automatic logic f(input logic [19:0] x);
    return x == U;
  endfunction
  assign y = f(a);
endmodule
