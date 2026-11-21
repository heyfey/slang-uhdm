// v11u504 VS/s18_isunknown_tern: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $isunknown(f(x)) ? 1 : 0; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
