interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(ifc i, output logic y);
  assign y = i.v;
endmodule
module top(output logic [1:0] o);
  ifc u [2] ();
  ch c0 (u[0], o[0]);
  ch c1 (u[1], o[1]);
endmodule
