package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
  localparam K = 8'd24;
endpackage
module top #(parameter L = 8'd24) (input logic [7:0] a, input logic [7:0] b, output logic y);
  assign y = a inside {L};
endmodule
