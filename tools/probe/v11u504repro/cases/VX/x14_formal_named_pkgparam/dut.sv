// v11u504 VX/x14_formal_named_pkgparam: attack grid of pass 504.
package p;
  parameter int a = 5;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
