// v11u504 VX/x27_sys_import_clone: attack grid of pass 504.
package q;
  function int f (int a); return a - 1; endfunction
endpackage
package p;
  import q::*;
  function int c (int x); return $countones(f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
