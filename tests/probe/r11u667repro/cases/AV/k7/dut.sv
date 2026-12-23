package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
interface ifc; pk::T [1:0] arr; endinterface
module top(input logic [45:0] x, output logic o);
  ifc i();
  assign o = ^i.arr[0];
endmodule
