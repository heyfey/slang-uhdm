// r11u504 FN: a named call with one literal actual in a package return.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x); return f(.b(2), .a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
