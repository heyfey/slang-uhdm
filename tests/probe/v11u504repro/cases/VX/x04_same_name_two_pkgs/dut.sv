// v11u504 VX/x04_same_name_two_pkgs: attack grid of pass 504.
package q;
  function int f (int a); return a + 2; endfunction
endpackage
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x) + q::f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
