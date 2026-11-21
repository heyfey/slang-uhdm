// v11u504 VK/k45_based_lit: attack grid of pass 504.
package p;
  function int f (int a); return a + 4'd1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
