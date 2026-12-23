package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
interface ifc; pk::T arr [2]; logic o; modport m(input arr, output o); endinterface
module leaf(ifc.m p);
  assign p.o = ^p.arr[0];
endmodule
module top(output logic o, output logic o2);
  ifc i(); ifc j();
  leaf d(.p(i)); leaf d2(.p(j));
  assign o = i.o; assign o2 = j.o;
endmodule
