interface ifc; logic [2:0] arr; logic sel; logic a; modport m(input arr, sel, output a); endinterface
module leaf(ifc.m p);
  logic [1:0] s;
  always_comb begin s = p.sel; p.a = p.arr[s]; end
endmodule
module top(output logic a);
  ifc i();
  leaf d(.p(i.m));
  assign a = i.a;
endmodule
