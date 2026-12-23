package p;
  localparam W = 8;
  localparam logic [7:0] U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  assign y = a inside {U};
endmodule
