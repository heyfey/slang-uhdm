package p;
  parameter int V = 31;
endpackage
module top import p::*; #(
    parameter int W = 31,
    parameter logic [W:0] P = 32'hac533bf4
) (output logic [31:0] o);
  assign o = P;
endmodule
