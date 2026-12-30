// § modArrBoundBitsTypeFolds868
package pkg;
  typedef struct packed { logic a, b; } st_t;
endpackage
interface ifc; logic x; endinterface
module top();
  ifc u [$bits(pkg::st_t)-1:0] ();
endmodule
