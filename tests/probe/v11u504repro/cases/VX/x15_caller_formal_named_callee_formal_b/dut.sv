// v11u504 VX/x15_caller_formal_named_callee_formal_b: attack grid of pass 504.
package p;
  function int f (int a, int b); return a + 1; endfunction
  function int c (int b, int y); return f(b, y); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
