package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } S;
  typedef struct { S sub [2]; logic f; } O;
endpackage
interface ifc; import pk::*; T arr [2]; modport m(output arr); endinterface
module leaf(ifc.m p, input logic [3:0] v); always_comb begin p.arr[1].d = v; p.arr[1].n = 0; p.arr[0] = '0; end endmodule
module top(input logic [3:0] v, output logic [3:0] o); ifc i(); leaf d(.p(i.m), .v(v)); assign o = i.arr[1].d; endmodule
