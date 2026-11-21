// v11u504 VN/n17_named_in_countones: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return $countones(f(.b(y), .a(x))); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
