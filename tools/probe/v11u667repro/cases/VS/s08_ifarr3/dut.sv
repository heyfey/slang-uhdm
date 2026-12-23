package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } S;
  typedef struct { S sub [2]; logic f; } O;
endpackage
interface ifc; import pk::*; T arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].d; endmodule
module top(output logic [2:0] o); ifc i [3] (); leaf d0(.p(i[0].m), .o(o[0])); leaf d1(.p(i[1].m), .o(o[1])); leaf d2(.p(i[2].m), .o(o[2])); endmodule
