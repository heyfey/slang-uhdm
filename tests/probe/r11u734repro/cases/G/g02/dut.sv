package p;
  parameter int W = 4;
  parameter logic [W-1:0] On = 4'b0101;
endpackage
module top import p::*; (input logic [3:0] a, output logic o);
  always_comb begin
    o = a == On;
  end
endmodule
