// v11u504 VN/n_cmp_named: attack grid of pass 504.
package p;
  function int f (int a, int b); return a == b; endfunction
  function int c (int x, int y); return f(.a(x), .b(y)); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
