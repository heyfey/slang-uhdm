typedef struct packed { int n; logic [3:0] d; } T;
interface ifc; T arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].d; endmodule
module top(output logic o); ifc i(); leaf d(.p(i.m), .o(o)); endmodule
