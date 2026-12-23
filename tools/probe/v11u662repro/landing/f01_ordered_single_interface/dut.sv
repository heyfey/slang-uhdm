interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(ifc i, output logic y);
  assign y = i.v;
endmodule
module top(output logic o);
  ifc u ();
  ch c (u, o);
endmodule
