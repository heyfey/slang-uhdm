// v11u504 VX/x40_add_begin_end_named: attack grid of pass 504.
package p;
  function int f (int a); begin : blk return a + 1; end endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
