package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top #(parameter int K = 1) (output logic [2:0] a);
  ifc i();
  always_comb a = i.arr[K].a;
endmodule
