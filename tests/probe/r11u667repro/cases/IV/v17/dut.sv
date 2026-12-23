package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; logic [2:0] o; modport m(input arr, output o); endinterface
module leaf(ifc.m p, input logic s);
  always_comb if (s) p.o = p.arr[s].a; else p.o = 3'b0;
endmodule
module top(input logic [2:0] s, output logic [8:0] a);
  ifc i [3] ();
  for (genvar k = 0; k < 3; k++) begin : g
    leaf l(.p(i[k]), .s(s[k]));
    assign a[3*k +: 3] = i[k].o;
  end
endmodule
