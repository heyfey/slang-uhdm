// v11u504 VK/k51_auto: attack grid of pass 504.
package p;
  function automatic int f (int a); return a + 1; endfunction
  function automatic int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
