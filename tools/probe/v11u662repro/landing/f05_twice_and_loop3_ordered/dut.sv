interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(ifc i, output logic y);
  assign y = i.v;
endmodule
module top(output logic [4:0] o);
  ifc u ();
  for (genvar k = 0; k < 3; k++) begin : l
    ch c (u, o[k]);
  end
  ch c3 (u, o[3]);
  ch c4 (u, o[4]);
endmodule
