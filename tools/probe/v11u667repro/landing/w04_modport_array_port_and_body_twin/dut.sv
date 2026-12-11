interface ifc;
  logic v;
  modport m (input v);
endinterface
module cm(ifc.m i [2], output logic [1:0] y);
  assign y = {i[1].v, i[0].v};
endmodule
module top(output logic [1:0] o, output logic [1:0] p);
  ifc u [2] ();
  cm b (.i(u), .y(p));
  if (1) begin : g
    cm a (.i(u), .y(o));
  end
endmodule
