// v11u504 VS/s16_countones_lit: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $countones(f(3)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
