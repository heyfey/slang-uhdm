package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
endpackage
interface ifc; import pk::*; T arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].d; endmodule
module mid(ifc.m q, output logic [1:0] o); leaf d [2] (.p(q), .o(o)); endmodule
module top(output logic [1:0] o); ifc i(); mid m(.q(i.m), .o(o)); endmodule
