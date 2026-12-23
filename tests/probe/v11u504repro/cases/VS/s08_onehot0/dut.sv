// v11u504 VS/s08_onehot0: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $onehot0(f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
