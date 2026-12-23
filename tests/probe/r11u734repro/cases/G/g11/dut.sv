package p;
  parameter int W = 4;
  typedef logic [W-1:0] t;
  parameter t On = 4'b0101;
endpackage
module top import p::*; (input logic [3:0] a, output logic [3:0] o);
  always_comb begin
    o = a & On;
  end
endmodule
