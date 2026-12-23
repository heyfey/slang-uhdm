package p;
  parameter int W = 31;
endpackage
interface ifc import p::*; #(parameter logic [W:0] P = 32'h1);
  logic [31:0] v;
  assign v = P;
endinterface
module top (output logic [31:0] o);
  ifc u();
  assign o = u.v;
endmodule
