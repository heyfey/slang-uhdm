package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  wire t;
  assign t = a inside {U};
  assign y = t;
endmodule
