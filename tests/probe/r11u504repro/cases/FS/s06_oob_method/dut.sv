// r11u504 FS: the call under $countones in an OUT-OF-BLOCK package class method return.
package p;
  function int f (int a); return a - 1; endfunction
  class K; extern static function int m (int x); endclass
  function int K::m (int x); return $countones(f(x)); endfunction
endpackage
module top; int r; initial r = p::K::m(1); endmodule
