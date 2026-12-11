package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
endpackage
interface ifc; pk::T x; pk::T arr [2]; modport m(input x, arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].d; endmodule
module top(output logic o); ifc i(); leaf d(.p(i.m), .o(o)); endmodule
