// v11u504 VK/k52_static_kw: attack grid of pass 504.
package p;
  function static int f (int a); return a + 1; endfunction
  function static int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
