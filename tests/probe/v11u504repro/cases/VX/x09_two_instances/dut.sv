// v11u504 VX/x09_two_instances: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module m1; int r; initial r = p::c(1); endmodule
module top; m1 a(); m1 b(); endmodule
