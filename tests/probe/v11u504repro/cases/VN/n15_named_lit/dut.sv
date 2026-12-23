// v11u504 VN/n15_named_lit: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x); return f(.a(3), .b(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
