interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(i, y);
  ifc.m i;
  output logic y;
  assign y = i.v;
endmodule
module top(output logic o, output logic p);
  ifc u ();
  ch c0 (u, o);
  ch c1 (.i(u), .y(p));
endmodule
