// v11u504 VX/x07_class_static_caller: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  class K; static function int m (int x); return f(x); endfunction endclass
endpackage
module top; int r; initial r = p::K::m(1); endmodule
