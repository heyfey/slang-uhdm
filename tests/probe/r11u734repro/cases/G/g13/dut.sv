package p;
  parameter int W = 4;
  typedef logic [W-1:0] t;
  parameter t On = 4'b0101;
  parameter t Off = 4'b1010;
endpackage
module top import p::*; (input logic [3:0] a, output logic o);
  always_comb begin
    o = (a == On) || (a == Off);
  end
endmodule
