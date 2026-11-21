// v11u504 VX/x03_pkg_import_pkg: attack grid of pass 504.
package q;
  function int f (int a); return a + 1; endfunction
endpackage
package p;
  import q::*;
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
