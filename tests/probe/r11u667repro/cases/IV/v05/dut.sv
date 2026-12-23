package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top(input logic s, output logic [2:0] a);
  ifc f [3] ();
  always_comb a = f[1].arr[s].a;
endmodule
