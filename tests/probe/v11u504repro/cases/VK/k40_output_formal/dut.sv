// v11u504 VK/k40_output_formal: attack grid of pass 504.
package p;
  function int f (input int a, output int o); o = a; return a + 1; endfunction
  function int c (int x); int q; return f(x, q); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
