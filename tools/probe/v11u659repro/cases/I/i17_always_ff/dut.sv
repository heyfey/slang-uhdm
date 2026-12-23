package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
  localparam K = 8'd24;
endpackage
module top (input logic clk, input logic [7:0] a, output logic y);
  import p::*;
  always_ff @(posedge clk) y <= a inside {U};
endmodule
