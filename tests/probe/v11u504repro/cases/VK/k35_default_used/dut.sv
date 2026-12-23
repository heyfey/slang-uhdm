// v11u504 VK/k35_default_used: attack grid of pass 504.
package p;
  function int f (int a, int b = 1); return a + b; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
