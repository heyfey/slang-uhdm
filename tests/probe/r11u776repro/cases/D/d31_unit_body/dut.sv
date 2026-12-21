function automatic int f (int a, int b = 3); return a + b; endfunction
function automatic int c (int x); return f(x); endfunction
module top; int r; initial r = c(1); endmodule
