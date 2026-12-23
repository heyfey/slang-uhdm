package p;
  localparam W = 8;
  localparam W40 = 40;
  localparam U = 40'(24);
endpackage
module top (input logic [7:0] a, output logic y);
  import p::*;
  always_comb begin
    case (a)
      U: y = 1'b1;
      default: y = 1'b0;
    endcase
  end
endmodule
