package pex;
  let pick(v, i) = v[i];
endpackage
module top(input logic [3:0] a, input logic [1:0] k, output logic o);
  import pex::*;
  assign o = pick(a, k);
endmodule
