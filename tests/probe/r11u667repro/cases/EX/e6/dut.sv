package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; logic [2:0] arr [2]; endinterface
module top(input logic s, input logic [2:0] x, output logic [2:0] a);
  ifc i();
  always_comb a = i.arr[s];
endmodule
