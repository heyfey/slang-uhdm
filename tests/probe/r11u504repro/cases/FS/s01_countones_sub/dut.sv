// r11u504 FS: a kept call (a subtraction callee) under $countones in a package return.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $countones(f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
