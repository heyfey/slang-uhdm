package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
  parameter t D = 32'hac533bf4;
endpackage
interface ifc import p::*; #(parameter t P = D);
  logic [31:0] v;
  assign v = P;
endinterface
module top (output logic [31:0] o);
  ifc u();
  assign o = u.v;
endmodule
