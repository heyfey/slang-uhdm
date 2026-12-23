package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top(input logic s, output logic [2:0] a);
  ifc i();
  always_comb a = i.arr[s].a[1] ? 3'd1 : 'd0;
endmodule
