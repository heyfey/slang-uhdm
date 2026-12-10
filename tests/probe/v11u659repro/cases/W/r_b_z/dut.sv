package p;
  localparam W = 8;
  localparam U = (W)'('b1z0z_1z0z);
endpackage
module top (input logic [7:0] a, output logic y, output logic z);
  import p::*;
  assign y = a inside {U};
  assign z = a ==? U;
endmodule
