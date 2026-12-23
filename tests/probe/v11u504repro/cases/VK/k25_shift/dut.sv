// v11u504 VK/k25_shift: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x) << 1; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
