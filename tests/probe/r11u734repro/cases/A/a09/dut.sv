package p;
  parameter int W = 31;
endpackage
module top import p::*; #(
    parameter logic [W:0] P [2] = '{32'h1, 32'h2}
) (output logic [31:0] o);
  assign o = P[0];
endmodule
