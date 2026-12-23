package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; logic sel; logic [2:0] a; modport m(input arr, sel, output a); endinterface
module leaf(ifc.m p, input logic [1:0] q);
  logic s;
  always_comb begin s = p.sel; for (int k = 0; k < 2; k++) p.a = p.arr[k].a; end
endmodule
module top(input logic [1:0] q, output logic [2:0] a);
  ifc i();
  leaf d(.p(i.m), .q(q));
  assign a = i.a;
endmodule
