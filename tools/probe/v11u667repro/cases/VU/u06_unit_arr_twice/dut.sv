typedef struct { logic [3:0] sub [2]; logic f; } O;
interface ifc; O arr [2]; modport m(input arr); endinterface
module leaf(ifc.m p, output logic o); assign o = ^p.arr[1].f; endmodule
module top(output logic o, output logic q); ifc i(); ifc j(); leaf d(.p(i.m), .o(o)); leaf e(.p(j.m), .o(q)); endmodule
