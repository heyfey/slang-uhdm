package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; logic [2:0] o; modport m(input arr, output o); endinterface
module leaf(ifc.m p, input logic s);
  always_comb p.o = p.arr[s].a;
endmodule
module mid(ifc.m p, input logic s);
  leaf l(.p(p), .s(s));
endmodule
module top(input logic s, output logic [2:0] a);
  ifc i();
  mid m(.p(i), .s(s));
  assign a = i.o;
endmodule
