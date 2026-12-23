// v11u504 VC/c06_mod_func: attack grid of pass 504.
module top; function int f (int a); return a + 1; endfunction
 function int c (int x); return f(x); endfunction
 int r; initial r = c(1); endmodule
