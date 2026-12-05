// RESIDUE / abstention (A) of § defPortLowConnRepNet580 — a GENERIC interface port, leaf in a gen loop then direct: golden binds the def LowConn to logic_net work@leaf.p, ours does not (the generic-interface arm keeps its own lookup); more differs in the elaborated view
interface ifc; logic v; endinterface
module leaf(interface p, input logic a, output logic b);
  assign p.v = a;
  assign b = p.v;
endmodule
module top(input logic [1:0] x, output logic [1:0] y, output logic z);
  ifc i0(); ifc i1(); ifc i2();
  for (genvar h = 0; h < 1; h++) begin : gh
    leaf u(.p(i0), .a(x[h]), .b(y[h]));
  end
  leaf u2(.p(i2), .a(x[0]), .b(z));
endmodule
