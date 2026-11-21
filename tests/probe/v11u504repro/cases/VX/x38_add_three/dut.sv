// v11u504 VX/x38_add_three: attack grid of pass 504.
package p;
  function int f (int a, int b, int d); return a + b + d; endfunction
  function int c (int x, int y, int z); return f(x, y, z); endfunction
endpackage
module top; int r; initial r = p::c(1, 2, 3); endmodule
