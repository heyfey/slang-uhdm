typedef struct packed { logic [2:0] a; logic b; } T;
interface ifc; T arr [2]; logic sel; logic [2:0] a; modport m(input arr, sel, output a); endinterface
module leaf(ifc.m p);
  logic s;
  always_comb begin s = p.sel; p.a = p.arr[s].a; end
endmodule
module top(output logic [2:0] a);
  ifc i();
  leaf d(.p(i.m));
  assign a = i.a;
endmodule
