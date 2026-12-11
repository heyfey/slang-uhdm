package pk;
  typedef struct packed { int n; logic [3:0] d; } T;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } S;
  typedef struct { S sub [2]; logic f; } O;
endpackage
module top(output logic o); import pk::*; T x; T arr [2]; assign o = ^arr[1].d ^ ^x.d; endmodule
