package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
interface ifc; pk::T arr [3]; endinterface
module top(input logic [1:0] s, output logic [8:0] a);
  ifc i();
  for (genvar g = 0; g < 3; g++) begin : gg
    logic [1:0] t;
    assign t = s;
    assign a[g*3 +: 3] = i.arr[t].a;
  end
endmodule
