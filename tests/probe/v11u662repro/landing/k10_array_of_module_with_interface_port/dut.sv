interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(ifc i, output logic y);
  assign y = i.v;
endmodule
module top(output logic [1:0] o, output logic [1:0] p);
  ifc u ();
  ifc w [2] ();
  ch c [1:0] (u, o);
  ch d [1:0] (w, p);
endmodule
