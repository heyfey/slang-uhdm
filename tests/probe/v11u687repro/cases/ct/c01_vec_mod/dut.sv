package p;
  parameter int W = 4;
endpackage
module top import p::*; (input logic [1:0] c, input logic [3:0] d, output logic [15:0] o);
  always_comb begin
    o = '0;
    o[c*W +: W] = d;
  end
endmodule
