interface bus_if; logic [3:0] d; logic v; endinterface
module leaf(bus_if b [2], output logic [1:0] ok);
  assign ok = {b[1].v, b[0].v};
endmodule
module y02(input .lo(r[3:0]), input .hi(r[7:4]), output logic [1:0] ok);
  logic [7:0] r;
  bus_if bb [2] ();
  assign bb[0].d = r[3:0];
  assign bb[1].d = r[7:4];
  leaf u(.b(bb), .ok(ok));
endmodule
