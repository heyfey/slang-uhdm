// v11u504 VN/n20_named_bitsel: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); return f(.b(y[0]), .a(x[3:0])); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
