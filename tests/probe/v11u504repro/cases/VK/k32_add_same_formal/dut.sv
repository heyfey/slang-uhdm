// v11u504 VK/k32_add_same_formal: attack grid of pass 504.
package p;
  function int f (int a); return a + a; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
