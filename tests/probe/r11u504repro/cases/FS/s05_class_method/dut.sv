// r11u504 FS: the call under $countones in a package CLASS method return.
package p;
  function int f (int a); return a - 1; endfunction
  class K; static function int m (int x); return $countones(f(x)); endfunction endclass
endpackage
module top; int r; initial r = p::K::m(1); endmodule
