package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top import p::*; (input logic [7:0] a, output logic y);
  assign y = a inside {U};
endmodule
