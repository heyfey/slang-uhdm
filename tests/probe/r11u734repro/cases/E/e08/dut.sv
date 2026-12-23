package p;
  parameter int W = 31;
endpackage
module sub import p::*; #(
    parameter logic [W:0] P = 32'hac533bf4
) (output logic [31:0] o);
  assign o = P;
endmodule
module top (output logic [31:0] o1, output logic [31:0] o2, output logic [31:0] o3);
  sub u1(.o(o1));
  sub #(.P(32'h5)) u2(.o(o2));
  sub u3(.o(o3));
endmodule
