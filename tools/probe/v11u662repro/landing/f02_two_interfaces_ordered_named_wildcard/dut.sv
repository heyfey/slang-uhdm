interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(ifc i, ifc j, output logic y);
  assign y = i.v ^ j.v;
endmodule
module top(output logic o, output logic p, output logic y);
  ifc i ();
  ifc j ();
  ch c0 (i, j, o);
  ch c1 (.i(i), .j(j), .y(p));
  ch c2 (.*);
endmodule
