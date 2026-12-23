// v11u504 VX/x25_sys_user_user: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int g (int b); return b * 2; endfunction
  function int c (int x); return $countones(g(f(x))); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
