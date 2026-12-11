package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; logic [2:0] o; modport m(input arr, output o); endinterface
module leaf(ifc.m p, input logic s);
  always_comb p.o = p.arr[s].a;
endmodule
module top(input logic s, output logic [2:0] a, output logic [2:0] b);
  ifc i(); ifc j();
  leaf l1(.p(i), .s(s));
  leaf l2(.p(j), .s(~s));
  assign a = i.o; assign b = j.o;
endmodule
