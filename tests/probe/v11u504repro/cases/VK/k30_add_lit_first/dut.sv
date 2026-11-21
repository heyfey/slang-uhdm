// v11u504 VK/k30_add_lit_first: attack grid of pass 504.
package p;
  function int f (int a); return 2 + a; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
