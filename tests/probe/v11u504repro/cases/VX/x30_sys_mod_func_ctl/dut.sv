// v11u504 VX/x30_sys_mod_func_ctl: attack grid of pass 504.
module top; function int f (int a); return a - 1; endfunction
 function int c (int x); return $countones(f(x)); endfunction
 int r; initial r = c(1); endmodule
