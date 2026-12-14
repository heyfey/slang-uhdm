package p;
  parameter int W = 32;
  typedef logic [W-1:0] t;
endpackage
interface ifc import p::*; (output logic [31:0] o);
  parameter t P = 32'hac533bf4;
  assign o = P;
endinterface
module top (output logic [31:0] o);
  ifc u(.o(o));
endmodule
