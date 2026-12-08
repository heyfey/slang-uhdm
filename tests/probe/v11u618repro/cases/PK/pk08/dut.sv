package p;
  localparam N = 3;
  localparam W = N << 1;
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
endpackage
interface ifc import q::*; ();
  t x;
endinterface
module top import q::*; (input t i, output t o);
  ifc f();
  assign f.x = i;
  assign o = f.x;
endmodule
