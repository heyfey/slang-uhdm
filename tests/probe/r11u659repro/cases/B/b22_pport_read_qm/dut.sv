package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top #(parameter Q = 1) (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a inside {U};
endmodule
