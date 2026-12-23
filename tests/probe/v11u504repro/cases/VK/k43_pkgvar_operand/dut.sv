// v11u504 VK/k43_pkgvar_operand: attack grid of pass 504.
package p;
  int g0;
  function int f (int a); return a + g0; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
