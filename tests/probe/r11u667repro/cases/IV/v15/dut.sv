package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top(input logic s, output logic [2:0] a);
  ifc i();
  task automatic rd(input logic k, output logic [2:0] r);
    r = i.arr[k].a;
  endtask
  always_comb rd(s, a);
endmodule
