// v11u504 VK/k48_two_callers: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
  function int d (int y); return f(y) + 2; endfunction
endpackage
module top; int r, s; initial begin r = p::c(1); s = p::d(2); end endmodule
