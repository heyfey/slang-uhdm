// r11u504 FL: a returned formal whose actual is a caller LOCAL named like the callee's formal.
package p;
  function int f (int a); return a; endfunction
  function int c (int x); int a; a = x; return f(a); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
