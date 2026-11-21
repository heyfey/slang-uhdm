// v11u504 VK/k41_inout_caller: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (inout int x); return f(x); endfunction
endpackage
module top; int r, s; initial r = p::c(s); endmodule
