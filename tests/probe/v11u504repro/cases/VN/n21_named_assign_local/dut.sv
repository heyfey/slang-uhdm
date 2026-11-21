// v11u504 VN/n21_named_assign_local: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); int t; t = f(.b(y), .a(x)); return t; endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
