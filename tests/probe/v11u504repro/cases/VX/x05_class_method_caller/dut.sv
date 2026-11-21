// v11u504 VX/x05_class_method_caller: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  class K; function int m (int x); return f(x); endfunction endclass
endpackage
module top; int r; initial begin p::K k; k = new; r = k.m(1); end endmodule
