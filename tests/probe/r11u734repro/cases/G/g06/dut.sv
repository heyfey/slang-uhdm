package p;
  parameter int W = 4;
  typedef logic [W-1:0] t;
  parameter t On = 4'b0101;
endpackage
module top import p::*; (input logic [3:0] a, input logic [1:0] s, output logic o);
  always_comb begin
    o = 1'b0;
    case (s)
      2'd1: o = a == On;
      default: o = 1'b0;
    endcase
  end
endmodule
