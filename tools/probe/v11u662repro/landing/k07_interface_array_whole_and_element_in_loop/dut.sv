interface ifc;
  logic v;
  modport m (input v);
endinterface
module ch(ifc i, output logic y);
  assign y = i.v;
endmodule
module ca(ifc i [2], output logic [1:0] y);
  assign y = {i[1].v, i[0].v};
endmodule
module top(output logic [1:0] o, output logic [1:0] p);
  ifc u [2] ();
  for (genvar k = 0; k < 2; k++) begin : l
    ch c (u[k], o[k]);
  end
  ca a (u, p);
endmodule
