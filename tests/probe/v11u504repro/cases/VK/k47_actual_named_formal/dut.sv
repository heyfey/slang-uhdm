// v11u504 VK/k47_actual_named_formal: attack grid of pass 504.
package p;
  function int f (int a, int b); return a + b; endfunction
  function int c (int b, int a); return f(b, a); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
