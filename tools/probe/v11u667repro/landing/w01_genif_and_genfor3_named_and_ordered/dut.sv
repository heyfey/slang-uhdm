interface ifc;
  logic v;
  modport m (input v);
endinterface
module ca(ifc i [2], output logic [1:0] y);
  assign y = {i[1].v, i[0].v};
endmodule
module top(output logic [1:0] o, output logic [1:0] p [3]);
  ifc u [2] ();
  if (1) begin : g
    ca a (.i(u), .y(o));
  end
  for (genvar k = 0; k < 3; k++) begin : l
    ca a (u, p[k]);
  end
endmodule
