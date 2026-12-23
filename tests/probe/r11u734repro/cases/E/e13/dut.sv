package p;
  parameter int W = 31;
endpackage
module top import p::*; #(
    parameter logic [31:W] P = 1'b1
) (output logic o);
  assign o = P;
endmodule
