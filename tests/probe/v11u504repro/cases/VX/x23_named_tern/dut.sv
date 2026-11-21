// v11u504 VX/x23_named_tern: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return x ? f(.b(y), .a(x)) : 0; endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
