package pk;
  typedef enum logic [1:0] {A, B} E;
  typedef enum bit [1:0] {C, D} EB;
  typedef logic [2:0] V;
  typedef bit [2:0] BT;
  typedef union packed { logic [3:0] x; logic [3:0] y; } U;
  typedef struct packed { logic [3:0] a; logic b; } L;
  typedef struct packed { logic [3:0] d; logic signed [2:0] q; } T;
endpackage
interface ifc; import pk::*; T x; T arr [2]; logic o; modport m(input x, arr, output o); endinterface
module leaf(ifc.m p); assign p.o = ^p.arr[1].d ^ ^p.x.d; endmodule
module top(output logic o); ifc i(); leaf d(.p(i.m)); assign o = i.o; endmodule
