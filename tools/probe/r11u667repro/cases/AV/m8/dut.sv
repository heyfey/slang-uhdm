package pk;
  typedef struct packed { logic [5:0] num; logic valid; } R;
  typedef struct packed { R [2:0] regTag; logic [1:0] ptr; } T;
endpackage
interface ifc; pk::T arr [2]; logic o; modport m(input arr, output o); endinterface
module leaf(ifc.m p);
  assign p.o = ^p.arr[0];
endmodule
module mid(ifc.m p);
  leaf l(.p(p));
endmodule
module top(output logic [2:0] o);
  ifc i [3] ();
  for (genvar k = 0; k < 3; k++) begin : g
    mid m(.p(i[k]));
    assign o[k] = i[k].o;
  end
endmodule
