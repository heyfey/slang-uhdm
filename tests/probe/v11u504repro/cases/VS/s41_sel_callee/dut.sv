// v11u504 VS/s41_sel_callee: attack grid of pass 504.
package p;
  function int f (int a); return a[3:0]; endfunction
  function int c (int x); return $countones(f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
