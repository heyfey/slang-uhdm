// r11u504 FS: the call under $countones in a package function reached through a wildcard import.
package q;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $countones(f(x)); endfunction
endpackage
package p;
  import q::*;
  function int d (int x); return c(x); endfunction
endpackage
module top; int r; initial r = p::d(1); endmodule
