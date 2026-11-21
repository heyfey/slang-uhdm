// v11u504 VX/x34_add_loop: attack grid of pass 504.
package p;
  function int f (int a); int s; s = 0; for (int i = 0; i < 2; i++) s = s + a; return s; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
