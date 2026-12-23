package p;
  typedef logic [3:0] t;
  parameter t On = 4'b0101;
endpackage
module top import p::*; (input logic [3:0] a, output logic o);
  always_comb begin
    o = a == On;
  end
endmodule
