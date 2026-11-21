// v11u504 VN/n26_named_xpkg: attack grid of pass 504.
package q;
  function int f (int a, int b); return a - b; endfunction
endpackage
package p;
  function int c (int x, int y); return q::f(.b(y), .a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
