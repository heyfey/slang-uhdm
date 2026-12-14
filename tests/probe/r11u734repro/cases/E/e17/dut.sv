package p;
  parameter int unsigned W = 33;
  parameter int N = 2;
endpackage
module sub import p::*; #(
    parameter logic [W:0] P [N] = '{34'h1, 34'h2}
) (output logic [33:0] o);
  assign o = P[0];
endmodule
module top (output logic [33:0] o1, output logic [33:0] o2, output logic [33:0] o3);
  sub u1(.o(o1));
  sub #(.P('{34'h5, 34'h6})) u2(.o(o2));
  sub u3(.o(o3));
endmodule
