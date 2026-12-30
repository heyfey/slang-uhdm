package pkg;
  typedef struct packed { logic a, b; } st_t;
endpackage
interface ifc; logic x; endinterface
interface outer;
  ifc u [$bits(pkg::st_t)-1:0] ();
endinterface
module top();
  outer o();
endmodule
