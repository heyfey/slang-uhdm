package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
interface ifc; pk::T arr [2]; logic o; modport m(input arr, output o); endinterface
module leaf(ifc.m p);
  assign p.o = ^p.arr[1];
endmodule
module top #(parameter bit EN = 1) (output logic o);
  ifc i();
  if (EN) begin : g
    leaf d(.p(i));
  end
  assign o = i.o;
endmodule
