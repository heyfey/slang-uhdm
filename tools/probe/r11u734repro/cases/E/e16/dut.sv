package p;
  parameter int unsigned W = 33;
  parameter int N = 2;
endpackage
module top #(
    parameter logic [p::W:0] P [p::N] = '{34'h1, 34'h2}
) (output logic [33:0] o);
  assign o = P[0];
endmodule
