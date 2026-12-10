package p;
  localparam W = 8;
  localparam U = (W)'('b??1?_????);
endpackage
interface ifc (input logic [7:0] a);
  import p::*;
  logic y;
  assign y = a inside {U};
endinterface
module top (input logic [7:0] a, output logic y);
  ifc i(.a(a));
  assign y = i.y;
endmodule
