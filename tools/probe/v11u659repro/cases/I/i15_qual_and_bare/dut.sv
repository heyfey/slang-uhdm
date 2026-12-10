package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
  localparam K = 8'd24;
endpackage
module top (input logic [7:0] a, input logic [7:0] b, output logic y, output logic z);
  import p::*;
  assign y = a inside {p::U};
  assign z = a inside {U};
endmodule
