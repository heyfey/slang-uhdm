// r11u504 FN: a named-argument call to a subtraction callee (kept in both versions) in a package return.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return f(.b(y), .a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
