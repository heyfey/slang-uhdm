package pk; typedef struct packed { logic [2:0] a; logic b; } T; typedef struct packed { T [1:0] in; } U; endpackage
interface ifc; pk::U arr [2]; endinterface
module top(input logic s, input logic t, output logic [2:0] a);
  ifc i();
  always_comb a = i.arr[s].in[t].a;
endmodule
