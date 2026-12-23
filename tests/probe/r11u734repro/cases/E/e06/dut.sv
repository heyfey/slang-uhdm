package p;
  parameter int W = 31;
endpackage
module top import p::W; #(
    parameter logic [W:0] P = 32'hac533bf4
) (output logic [31:0] o);
  assign o = P;
endmodule
