// v11u504 VS/s31_local_init: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); int t; t = $countones(f(x)); return t; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
