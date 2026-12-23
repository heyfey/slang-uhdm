package p;
  parameter int w = 3;
  logic [3:0] v;
endpackage
interface ifc;
  import p::*;
  logic [3:0] v;
  logic [w:0] q;
  modport m (input v, input q);
endinterface
module c (ifc.m i, output logic [3:0] o);
  assign o = i.v;
endmodule
module top (output logic [3:0] o);
  ifc i();
  c u(.i(i), .o(o));
  assign i.v = 4'h2; assign i.q = '0;
endmodule
