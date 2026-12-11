interface ifc; logic [3:0] arr [2]; logic s; logic [3:0] a; modport m(input arr, s, output a); endinterface
module leaf(ifc.m p);
  always_comb p.a = p.arr[p.s];
endmodule
module top(input logic [7:0] x, input logic s, output logic [3:0] o);
  ifc i();
  leaf d(.p(i.m));
  for (genvar g = 0; g < 2; g++) begin : g_in
    assign i.arr[g] = x[g*4 +: 4];
  end
  assign i.s = s;
  assign o = i.a;
endmodule
