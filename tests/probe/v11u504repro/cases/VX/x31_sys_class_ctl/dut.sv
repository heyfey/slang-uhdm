// v11u504 VX/x31_sys_class_ctl: attack grid of pass 504.
class K; static function int f (int a); return a - 1; endfunction
 static function int c (int x); return $countones(f(x)); endfunction endclass
module top; int r; initial r = K::c(1); endmodule
