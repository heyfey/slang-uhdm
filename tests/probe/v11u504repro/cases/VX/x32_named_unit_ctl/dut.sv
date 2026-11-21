// v11u504 VX/x32_named_unit_ctl: attack grid of pass 504.
function int f (int a, int b); return a - b; endfunction
function int c (int x, int y); return f(.b(y), .a(x)); endfunction
module top; int r; initial r = c(1, 2); endmodule
