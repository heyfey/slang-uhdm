package p;
  localparam W = 8;
  localparam S = 8'b??1?_????;
  localparam U = (W)'('b??1?_????);
endpackage
module top (input logic [7:0] a, output logic y, output logic z);
  import p::*;
  localparam Q = 1;
  if (Q == 1) begin : g
    assign y = a inside {U};
    assign z = a inside {S};
  end
endmodule
