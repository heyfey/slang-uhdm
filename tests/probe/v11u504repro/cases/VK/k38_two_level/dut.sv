// v11u504 VK/k38_two_level: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int g (int y); return f(y); endfunction
  function int c (int x); return g(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
