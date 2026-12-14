package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t D = 32'hac533bf4;
endpackage
module sub import p::*; #(parameter t P = D) (output logic [31:0] o);
  assign o = P;
endmodule
module top (output logic [31:0] o1, output logic [31:0] o2, output logic [31:0] o3);
  sub u1(.o(o1));
  sub u2(.o(o2));
  sub u3(.o(o3));
endmodule
