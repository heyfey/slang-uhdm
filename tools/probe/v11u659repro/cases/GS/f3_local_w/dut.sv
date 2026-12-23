package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output wire y, output logic [2:0] z);
  import p::*;
  for (genvar i = 0; i < 3; i++) begin : g
    wire t;
    assign t = a inside {U};
  end
  assign y = 1'b0;
  assign z = '0;
endmodule
