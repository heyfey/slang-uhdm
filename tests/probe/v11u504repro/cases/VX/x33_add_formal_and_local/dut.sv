// v11u504 VX/x33_add_formal_and_local: attack grid of pass 504.
package p;
  function int f (int a); int t; t = 1; return a + t; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
