// v11u504 VX/x06_class_oob_caller: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  class K; extern function int m (int x); endclass
  function int K::m (int x); return f(x); endfunction
endpackage
module top; int r; initial begin p::K k; k = new; r = k.m(1); end endmodule
