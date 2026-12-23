// v11u504 VN/n30_named_in_cast: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return int'(f(.b(y), .a(x))); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
