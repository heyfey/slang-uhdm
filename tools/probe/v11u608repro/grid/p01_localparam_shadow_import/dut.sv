package p;
  parameter int W = 4;
endpackage
module top (output logic [7:0] o);
  import p::*;
  localparam int W2 = W;
  if (1) begin : g
    localparam int W = 6;
    assign o = W + W2;
  end
endmodule
