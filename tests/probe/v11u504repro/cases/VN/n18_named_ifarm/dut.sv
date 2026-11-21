// v11u504 VN/n18_named_ifarm: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); if (x) return f(.b(y), .a(x)); return 0; endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
