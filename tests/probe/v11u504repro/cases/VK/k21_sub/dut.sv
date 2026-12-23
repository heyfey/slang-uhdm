// v11u504 VK/k21_sub: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x) - x; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
