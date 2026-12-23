package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } S;
  typedef struct { S sub [2]; logic f; } O;
endpackage
interface ifc; import pk::*; T arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].d; endmodule
module mid(output logic o); ifc i(); leaf d(.p(i.m), .o(o)); endmodule
module top(output logic o, output logic q); mid m0(.o(o)); mid m1(.o(q)); endmodule
