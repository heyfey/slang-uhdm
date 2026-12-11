package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; import pk::*; T arr [2]; endinterface
module top(input logic s, output logic [2:0] a);
  import pk::*;
  ifc i();
  wire w = s;
  always_comb begin
    a = 'd0;
    if (w) a = i.arr[w].a;
  end
endmodule
