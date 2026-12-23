// v11u504 VN/n27_named_class_static: attack grid of pass 504.
package p;
  class C; static function int f (int a, int b); return a - b; endfunction endclass
  function int c (int x, int y); return C::f(.b(y), .a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
