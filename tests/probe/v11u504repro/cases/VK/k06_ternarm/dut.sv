// v11u504 VK/k06_ternarm: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return x ? f(x) : 0; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
