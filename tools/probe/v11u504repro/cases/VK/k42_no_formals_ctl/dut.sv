// v11u504 VK/k42_no_formals_ctl: attack grid of pass 504.
package p;
  int g0;
  function int f (); return g0 + 1; endfunction
  function int c (int x); return f(); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
