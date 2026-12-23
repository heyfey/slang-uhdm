// v11u504 VS/s36_kind2_countones: attack grid of pass 504.
package p;
  function int f (int a); return $urandom(); endfunction
  function int c (int x); return $countones(f(x)); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
