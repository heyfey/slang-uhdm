// v11u504 VK/k33_caller_local: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); int t; t = x; return f(t); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
