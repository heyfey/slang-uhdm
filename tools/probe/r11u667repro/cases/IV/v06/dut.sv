package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [2]; endinterface
module top(input logic s, output logic [8:0] a);
  ifc f [3] ();
  for (genvar k = 0; k < 3; k++) begin : g
    assign a[k*3 +: 3] = f[k].arr[s].a;
  end
endmodule
