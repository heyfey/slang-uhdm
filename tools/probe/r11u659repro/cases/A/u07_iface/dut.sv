package p;
  localparam [19:0] U = 20'h0_8000;
endpackage
interface ifc (input logic [19:0] a);
  import p::*;
  logic y;
  assign y = a == U;
endinterface
module top (input logic [19:0] a, output logic y);
  ifc i(.a(a));
  assign y = i.y;
endmodule
