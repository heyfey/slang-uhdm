// v11u504 VK/k34_shadow_block: attack grid of pass 504.
package p;
  function int f (int a); begin int a2; a2 = 1; return a + 1; end endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
