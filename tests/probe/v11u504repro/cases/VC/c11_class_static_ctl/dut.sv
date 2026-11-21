// v11u504 VC/c11_class_static_ctl: attack grid of pass 504.
class C; static function int f (int a); return a + 1; endfunction
 static function int c (int x); return f(x); endfunction endclass
module top; int r; initial r = C::c(1); endmodule
