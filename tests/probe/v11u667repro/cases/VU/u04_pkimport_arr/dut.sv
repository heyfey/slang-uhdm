package pk; typedef struct { logic [3:0] sub [2]; logic f; } O; endpackage
interface ifc; import pk::*; O arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].f; endmodule
module top(output logic o); ifc i(); leaf d(.p(i.m), .o(o)); endmodule
