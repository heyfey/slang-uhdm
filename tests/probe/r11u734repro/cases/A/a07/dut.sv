package p;
  parameter int W = 32;
endpackage
module top import p::*; #(
    parameter logic [W-1:0] P = 32'hac533bf4
) (output logic [31:0] o);
  assign o = P;
endmodule
