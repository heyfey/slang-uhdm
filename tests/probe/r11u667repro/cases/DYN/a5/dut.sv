typedef struct packed { logic [2:0] a; logic b; } T;
interface ifc; T arr; logic sel; logic [2:0] a; modport m(input arr, sel, output a); endinterface
module leaf(ifc.m p);
  logic [2:0] s;
  always_comb begin s = p.sel; p.a = p.arr.a[s]; end
endmodule
module top(output logic [2:0] a);
  ifc i();
  leaf d(.p(i.m));
  assign a = i.a;
endmodule
