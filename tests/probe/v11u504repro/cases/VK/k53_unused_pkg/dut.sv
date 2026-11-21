// v11u504 VK/k53_unused_pkg: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; endmodule
