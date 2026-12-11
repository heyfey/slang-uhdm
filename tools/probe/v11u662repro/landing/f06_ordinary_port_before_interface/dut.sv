interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(input logic a, ifc i, output logic y);
  assign y = i.v ^ a;
endmodule
module top(input logic a, output logic o);
  ifc u ();
  ch c (a, u, o);
endmodule
