package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { logic [2:0] a; logic b; } T;
endpackage
interface ifc; pk::R [1:0] arr; endinterface
module top(input logic [45:0] x, output logic o);
  ifc i();
  assign o = ^i.arr[0];
endmodule
