package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
  localparam K = 8'd24;
endpackage
module top (input logic [7:0] a, input logic [7:0] b, output logic [1:0] y);
  import p::*;
  assign y[0] = a inside {U};
  assign y[1] = 1'b0;
endmodule
