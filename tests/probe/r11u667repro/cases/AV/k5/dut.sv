package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
module top(input logic [45:0] x, output logic o);
  pk::T arr [2];
  assign o = ^arr[0];
endmodule
