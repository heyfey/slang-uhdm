// v11u504 VK/k46_unsigned_formal: attack grid of pass 504.
package p;
  function int unsigned f (int unsigned a); return a + 1; endfunction
  function int unsigned c (int unsigned x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
