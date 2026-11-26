package a;
  typedef struct packed { logic [1:0] x; logic [1:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [9:0] t;
endpackage
interface ifc import b::*; ();
  t d;
  modport m (input d);
endinterface
module dut (input logic [9:0] i, output logic [9:0] o);
  ifc u();
  assign u.d = i;
  assign o = u.d;
endmodule
