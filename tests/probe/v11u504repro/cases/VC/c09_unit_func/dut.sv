// v11u504 VC/c09_unit_func: attack grid of pass 504.
function int f (int a); return a + 1; endfunction
function int c (int x); return f(x); endfunction
module top; int r; initial r = c(1); endmodule
