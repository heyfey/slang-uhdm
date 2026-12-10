package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
module top (input logic [19:0] a, output logic y);
  import p::*;
  if (1) begin : g
    assign y = a == U;
  end
endmodule
