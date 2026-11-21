// v11u504 VX/x18_void_cast_ctx: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; initial void'(p::c(1)); endmodule
