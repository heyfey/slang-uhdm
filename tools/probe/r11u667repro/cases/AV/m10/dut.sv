package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
interface ifc; pk::T arr [2] = '{default: '0}; logic o; endinterface
module top(output logic o);
  ifc i();
  assign o = ^i.arr[0];
endmodule
