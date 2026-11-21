// v11u504 VS/s10_typename: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $typename(f(x)) == "int"; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
