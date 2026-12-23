package p;
  localparam W = 8 - 0;
endpackage
package q;
  import p::*;
  typedef logic [W-1:0] t;
  function automatic t f(t x); return x; endfunction
endpackage
module top import q::*; (input t i, output t o);
  assign o = f(i);
endmodule
