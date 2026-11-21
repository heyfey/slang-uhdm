// v11u504 VX/x08_two_importers: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module m1; import p::*; int r; initial r = c(1); endmodule
module m2; import p::*; int r; initial r = c(2); endmodule
module top; m1 a(); m2 b(); endmodule
