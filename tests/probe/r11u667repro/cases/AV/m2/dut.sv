package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef enum logic [1:0] {A, B} E;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
interface ifc; pk::T arr; logic o; modport m(input arr, output o); endinterface
module leaf(ifc.m p);
  assign p.o = ^p.arr;
endmodule
module top(output logic o);
  ifc i();
  leaf d(.p(i.m));
  assign o = i.o;
endmodule
