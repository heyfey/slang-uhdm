package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } S;
  typedef struct { S sub [2]; logic f; } O;
endpackage
interface ifc; import pk::*; T arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].d; endmodule
module top(output logic [2:0] o); for (genvar k = 0; k < 3; k++) begin : g ifc i(); leaf d(.p(i.m), .o(o[k])); end endmodule
