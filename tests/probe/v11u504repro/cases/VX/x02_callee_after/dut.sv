// v11u504 VX/x02_callee_after: attack grid of pass 504.
package p;
  function int c (int x); return f(x); endfunction
  function int f (int a); return a + 1; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
