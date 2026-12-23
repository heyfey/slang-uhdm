// v11u504 VS/s37_class_static: attack grid of pass 504.
package p;
  class C; static function int f (int a); return a - 1; endfunction endclass
  function int c (int x); return $countones(C::f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
