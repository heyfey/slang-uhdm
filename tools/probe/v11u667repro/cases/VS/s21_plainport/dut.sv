package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } S;
  typedef struct { S sub [2]; logic f; } O;
endpackage
interface ifc; import pk::*; T arr [2]; endinterface
module leaf(ifc p, output logic o); assign o = ^p.arr[1].d; endmodule
module top(output logic o); ifc i(); leaf d(.p(i), .o(o)); endmodule
