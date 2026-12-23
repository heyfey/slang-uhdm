package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output wire y, output logic [2:0] z);
  import p::*;
  if (1) begin : g
    assign y = a inside {U};
  end
  assign z = '0;
endmodule
