// v11u504 VX/x35_add_tern_body: attack grid of pass 504.
package p;
  function int f (int a); return a ? a + 1 : 0; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
